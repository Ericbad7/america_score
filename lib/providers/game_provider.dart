import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/game_rule.dart';
import '../models/game_session.dart';
import '../models/player.dart';
import '../models/global_stat.dart';
import '../models/app_settings.dart';
import '../services/game_engine.dart';
import '../services/isar_service.dart';
import '../services/voice_service.dart';
import 'package:isar/isar.dart';

final isarServiceProvider = Provider<IsarService>((ref) {
  return IsarService();
});

final voiceServiceProvider = Provider<VoiceService>((ref) {
  return VoiceService();
});

final gameSessionProvider = StateNotifierProvider<GameNotifier, GameSession?>((ref) {
  final isarService = ref.watch(isarServiceProvider);
  final voiceService = ref.watch(voiceServiceProvider);
  return GameNotifier(isarService, voiceService);
});

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings?>((ref) {
  final isarService = ref.watch(isarServiceProvider);
  return SettingsNotifier(isarService);
});

class SettingsNotifier extends StateNotifier<AppSettings?> {
  final IsarService _isarService;

  SettingsNotifier(this._isarService) : super(null) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    state = await _isarService.getSettings();
  }

  Future<void> updateSettings(AppSettings settings) async {
    await _isarService.saveSettings(settings);
    state = null;
    state = settings;
  }

  Future<void> resetStats() async {
    await _isarService.clearAllStats();
  }
}

final recentSessionsProvider = StreamProvider<List<GameSession>>((ref) {
  final isarService = ref.watch(isarServiceProvider);
  return isarService.isar.gameSessions.where().build().watch(fireImmediately: true);
});

class GameNotifier extends StateNotifier<GameSession?> {
  final IsarService _isarService;
  final VoiceService _voiceService;
  final _uuid = const Uuid();

  GameNotifier(this._isarService, this._voiceService) : super(null);

  Future<void> startNewGame({
    required List<String> playerNames,
    required GameRule rules,
  }) async {
    final session = GameSession()
      ..uuid = _uuid.v4()
      ..startedAt = DateTime.now()
      ..status = SessionStatus.ongoing;

    final players = playerNames.asMap().entries.map((entry) {
      return Player.create(
        uuid: _uuid.v4(),
        name: entry.value,
        order: entry.key,
      );
    }).toList();

    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.players.putAll(players);
      await _isarService.isar.gameRules.put(rules);
    });

    session.rule.value = rules;
    session.players.addAll(players);

    await _isarService.saveSession(session);
    state = session;
  }

  Future<void> loadSession(int id) async {
    final session = await _isarService.getSession(id);
    state = session;
  }

  Future<void> addRound({
    required String winnerUuid,
    required Map<String, int> loserPointsMap,
  }) async {
    if (state == null) return;

    final session = state!;
    GameEngine.processRound(
      session: session,
      winnerUuid: winnerUuid,
      loserPointsMap: loserPointsMap,
    );

    for (var player in session.players) {
      final wonRound = player.uuid == winnerUuid;
      final pointsAdded = loserPointsMap[player.uuid] ?? 0;
      final eliminated = session.history.last.eliminatedPlayerUuids.contains(player.uuid);
      final tookHugeRound = pointsAdded >= 50;
      
      await _isarService.updateGlobalStats(
        player.name,
        wonRound: wonRound,
        pointsAdded: pointsAdded,
        eliminated: eliminated,
        consecutiveWins: player.consecutiveWins,
        tookHugeRound: tookHugeRound,
      );
    }

    if (session.status == SessionStatus.completed) {
      final sortedPlayers = session.players.toList();
      sortedPlayers.sort((a, b) {
        if (a.isEliminated && !b.isEliminated) return 1;
        if (!a.isEliminated && b.isEliminated) return -1;
        if (session.rule.value?.mode == GameMode.winCount) {
          return b.score.compareTo(a.score);
        }
        return a.score.compareTo(b.score);
      });

      if (sortedPlayers.isNotEmpty) {
        final winner = sortedPlayers.first;
        await _isarService.updateGlobalStats(winner.name, wonSession: true);
        
        if (sortedPlayers.length > 1) {
          final second = sortedPlayers[1];
          await _isarService.updateGlobalStats(second.name, isSecond: true);
        }
      }
    }

    await _isarService.saveSession(session);
    await _updateHallOfFame(session, loserPointsMap);

    final reloadedSession = await _isarService.getSession(session.id!);
    state = reloadedSession;

    if (session.status == SessionStatus.completed) {
      await _voiceService.announceGameFinished(session);
    } else {
      await _voiceService.announceRoundResult(session);
    }
  }

  Future<void> undoRound() async {
    if (state == null) return;

    final session = state!;
    GameEngine.undoLastRound(session);

    await _isarService.saveSession(session);
    state = null;
    state = await _isarService.getSession(session.id!);
  }

  Future<void> restartGame() async {
    if (state == null) return;
    
    final currentSession = state!;
    final names = currentSession.players.map((p) => p.name).toList();
    final rules = GameRule()
      ..name = currentSession.rule.value?.name ?? "Standard Rules"
      ..mode = currentSession.rule.value?.mode ?? GameMode.pointsCumul
      ..quota = currentSession.rule.value?.quota
      ..bonusEnabled = currentSession.rule.value?.bonusEnabled ?? true
      ..bonusValue = currentSession.rule.value?.bonusValue ?? -10
      ..consecutiveWinsThreshold = currentSession.rule.value?.consecutiveWinsThreshold ?? 3
      ..aceValue = currentSession.rule.value?.aceValue ?? 11
      ..aceSpadesValue = currentSession.rule.value?.aceSpadesValue ?? 11
      ..card8Value = currentSession.rule.value?.card8Value ?? 50
      ..jokerValue = currentSession.rule.value?.jokerValue ?? 50
      ..jokerEnabled = currentSession.rule.value?.jokerEnabled ?? false;

    await startNewGame(playerNames: names, rules: rules);
  }

  Future<void> addPlayerToOngoingGame(String name) async {
    if (state == null || state!.status == SessionStatus.completed) return;

    final session = state!;
    final rules = session.rule.value!;
    
    int startingScore = 0;
    if (session.players.isNotEmpty) {
      if (rules.mode == GameMode.pointsCumul) {
        final lastPlayer = session.players.reduce((a, b) => a.score > b.score ? a : b);
        startingScore = lastPlayer.score + rules.newPlayerPenalty;
        if (rules.quota != null && startingScore >= rules.quota!) {
          startingScore = rules.quota! - 1;
        }
      }
    }

    final newPlayer = Player.create(
      uuid: _uuid.v4(),
      name: name,
      order: session.players.length,
    )..score = startingScore;

    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.players.put(newPlayer);
      session.players.add(newPlayer);
      await _isarService.saveSession(session);
    });

    state = null;
    state = await _isarService.getSession(session.id!);
  }

  Future<void> _updateHallOfFame(GameSession session, Map<String, int> lastRoundPoints) async {
    final hof = await _isarService.getHallOfFame();
    bool changed = false;

    lastRoundPoints.forEach((uuid, points) {
      if (points > hof.maxPointsInOneRound) {
        final player = session.players.firstWhere((p) => p.uuid == uuid);
        hof.maxPointsInOneRound = points;
        hof.maxPointsPlayerName = player.name;
        hof.maxPointsDate = DateTime.now();
        changed = true;
      }
    });

    if (session.history.length > hof.longestMatchRounds) {
      hof.longestMatchRounds = session.history.length;
      hof.longestMatchDate = DateTime.now();
      changed = true;
    }

    for (var player in session.players) {
      if (player.consecutiveWins > hof.maxConsecutiveWinsAllTime) {
        hof.maxConsecutiveWinsAllTime = player.consecutiveWins;
        hof.invinciblePlayerName = player.name;
        hof.invincibleDate = DateTime.now();
        changed = true;
      }
    }

    if (session.status == SessionStatus.completed) {
      final rules = session.rule.value;
      if (rules != null && rules.mode == GameMode.pointsCumul && rules.quota != null) {
        final winner = session.players.where((p) => !p.isEliminated).firstOrNull;
        if (winner != null && winner.score == rules.quota! - 1) {
          hof.lastSurvivorName = winner.name;
          hof.lastSurvivorDate = DateTime.now();
          changed = true;
        }
      }
    }

    if (changed) {
      await _isarService.saveHallOfFame(hof);
    }
  }
}
