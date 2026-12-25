import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/player.dart';
import '../models/game_rule.dart';
import '../models/game_session.dart';
import '../models/global_stat.dart';
import '../models/app_settings.dart';
import '../models/hall_of_fame.dart';

class IsarService {
  late Isar isar;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [PlayerSchema, GameRuleSchema, GameSessionSchema, GlobalStatSchema, AppSettingsSchema, HallOfFameSchema],
      directory: dir.path,
    );
  }

  // Hall of Fame operations
  Future<HallOfFame> getHallOfFame() async {
    final hof = await isar.hallOfFames.get(0);
    if (hof == null) {
      final newHof = HallOfFame();
      await isar.writeTxn(() => isar.hallOfFames.put(newHof));
      return newHof;
    }
    return hof;
  }

  Future<void> saveHallOfFame(HallOfFame hof) async {
    await isar.writeTxn(() => isar.hallOfFames.put(hof));
  }

  // Settings operations
  Future<AppSettings> getSettings() async {
    final settings = await isar.appSettings.get(0);
    if (settings == null) {
      final newSettings = AppSettings();
      await isar.writeTxn(() => isar.appSettings.put(newSettings));
      return newSettings;
    }
    return settings;
  }

  Future<void> saveSettings(AppSettings settings) async {
    await isar.writeTxn(() => isar.appSettings.put(settings));
  }

  Future<void> clearAllStats() async {
    await isar.writeTxn(() async {
      await isar.globalStats.clear();
    });
  }

  // Session operations
  Future<void> saveSession(GameSession session) async {
    await isar.writeTxn(() async {
      // Persist players state
      await isar.players.putAll(session.players.toList());
      
      await isar.gameSessions.put(session);
      await session.players.save();
      await session.rule.save();
    });
  }

  Future<GameSession?> getSession(int id) async {
    final session = await isar.gameSessions.get(id);
    if (session != null) {
      await session.players.load();
      await session.rule.load();
    }
    return session;
  }

  Future<List<GameSession>> getAllSessions() async {
    final sessions = await isar.gameSessions.where().findAll();
    for (var session in sessions) {
      await session.players.load();
      await session.rule.load();
    }
    return sessions;
  }

  // Player operations
  Future<void> savePlayer(Player player) async {
    await isar.writeTxn(() async {
      await isar.players.put(player);
    });
  }

  Future<void> putPlayers(List<Player> players) async {
    await isar.players.putAll(players);
  }

  // Rule operations
  Future<void> saveRule(GameRule rule) async {
    await isar.writeTxn(() async {
      await isar.gameRules.put(rule);
    });
  }

  Future<void> putRule(GameRule rule) async {
    await isar.gameRules.put(rule);
  }

  Future<List<GameRule>> getAllRules() async {
    return await isar.gameRules.where().findAll();
  }

  Future<List<GameRule>> getProfiles() async {
    return await isar.gameRules.filter().isProfileEqualTo(true).findAll();
  }

  Future<void> deleteProfile(int id) async {
    await isar.writeTxn(() async {
      await isar.gameRules.delete(id);
    });
  }

  Future<void> deleteSession(int id) async {
    await isar.writeTxn(() async {
      await isar.gameSessions.delete(id);
    });
  }

  // Statistics operations
  Future<void> updateGlobalStats(String playerName, {
    bool wonSession = false,
    bool isSecond = false,
    bool wonRound = false,
    int pointsAdded = 0,
    bool eliminated = false,
    int consecutiveWins = 0,
    bool tookHugeRound = false,
  }) async {
    await isar.writeTxn(() async {
      var stat = await isar.globalStats.filter().playerNameEqualTo(playerName).findFirst();
      
      stat ??= GlobalStat.init(playerName);

      if (wonSession) {
        stat.totalSessions += 1;
        stat.totalWins += 1;
      } else if (isSecond) {
        stat.totalSessions += 1;
        stat.secondPlaceFinishes += 1;
      } else if (wonRound || pointsAdded > 0 || eliminated) {
        // If it's a mid-game update but not a session win yet
        // We only increment totalSessions when the game ends
      }

      if (wonRound) stat.totalRoundsWon += 1;
      stat.totalPoints += pointsAdded;
      if (tookHugeRound) stat.hugeRoundsIntake += 1;
      if (eliminated) stat.timesEliminated += 1;
      if (consecutiveWins > stat.maxConsecutiveWins) {
        stat.maxConsecutiveWins = consecutiveWins;
      }
      
      stat.lastPlayed = DateTime.now();
      
      await isar.globalStats.put(stat);
    });
  }

  Future<List<GlobalStat>> getTopPlayers() async {
    return await isar.globalStats.where().sortByTotalWinsDesc().limit(10).findAll();
  }

  Future<Map<String, dynamic>> getHeadToHeadStats(String player1Name, String player2Name) async {
    final sessions = await isar.gameSessions.where().findAll();
    int player1Wins = 0;
    int player2Wins = 0;
    int commonSessions = 0;

    for (var session in sessions) {
      final p1 = session.players.where((p) => p.name == player1Name).firstOrNull;
      final p2 = session.players.where((p) => p.name == player2Name).firstOrNull;

      if (p1 != null && p2 != null) {
        commonSessions++;
        
        // Winner is the one not eliminated, or with lower score (points mode)
        // or higher score (wins mode)
        bool p1Better = false;
        if (!p1.isEliminated && p2.isEliminated) {
          p1Better = true;
        } else if (p1.isEliminated && !p2.isEliminated) {
          p1Better = false;
        } else {
          final mode = session.rule.value?.mode ?? GameMode.pointsCumul;
          if (mode == GameMode.pointsCumul) {
            p1Better = p1.score < p2.score;
          } else {
            p1Better = p1.score > p2.score;
          }
        }

        if (p1Better) {
          player1Wins++;
        } else {
          player2Wins++;
        }
      }
    }

    return {
      'commonSessions': commonSessions,
      'player1Wins': player1Wins,
      'player2Wins': player2Wins,
      'winRate1': commonSessions > 0 ? (player1Wins / commonSessions * 100).toStringAsFixed(1) : "0",
      'winRate2': commonSessions > 0 ? (player2Wins / commonSessions * 100).toStringAsFixed(1) : "0",
    };
  }
}
