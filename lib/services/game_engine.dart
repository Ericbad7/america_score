import '../models/game_rule.dart';
import '../models/game_session.dart';
import '../models/player.dart';
import '../models/round.dart';
import 'badge_engine.dart';

class GameEngine {
  static void processRound({
    required GameSession session,
    required String winnerUuid,
    required Map<String, int> loserPointsMap,
  }) {
    final rules = session.rule.value!;
    final roundNumber = session.history.length + 1;
    final round = Round()
      ..roundNumber = roundNumber
      ..winnerUuid = winnerUuid
      ..timestamp = DateTime.now();

    // 0. Save previous state for undo
    for (var player in session.players) {
      round.previousConsecutiveWins.add(
        PlayerPoint.create(player.uuid, player.consecutiveWins)
      );
    }

    // 1. Update winner's stats
    for (var player in session.players) {
      if (player.uuid == winnerUuid) {
        player.consecutiveWins += 1;
        
        // Handle win_count mode
        if (rules.mode == GameMode.winCount) {
          player.score += 1;
        }

        // Apply bonus if eligible (every X wins)
        if (rules.bonusEnabled && 
            player.consecutiveWins > 0 && 
            player.consecutiveWins % rules.consecutiveWinsThreshold == 0) {
          player.score += rules.bonusValue;
          round.bonusRecipientUuids.add(player.uuid!);
        }
      } else {
        // 2. Update losers' stats
        player.consecutiveWins = 0;
        
        if (loserPointsMap.containsKey(player.uuid)) {
          final points = loserPointsMap[player.uuid]!;
          round.loserPoints.add(PlayerPoint.create(player.uuid, points));
          
          if (rules.mode == GameMode.pointsCumul) {
            player.score += points;
          }
        }

        // Check for elimination
        if (rules.mode == GameMode.pointsCumul && 
            rules.quota != null && 
            player.score >= rules.quota!) {
          player.isEliminated = true;
          round.eliminatedPlayerUuids.add(player.uuid!);
        }
      }
    }

    // 3. Add to history
    final updatedHistory = session.history.toList();
    updatedHistory.add(round);
    session.history = updatedHistory;

    // 4. Update Badges
    BadgeEngine.updateBadges(session);

    // 5. Check if game is finished
    _checkGameFinished(session, rules);
  }

  static void _checkGameFinished(GameSession session, GameRule rules) {
    if (rules.mode == GameMode.pointsCumul) {
      final activePlayers = session.players.where((p) => !p.isEliminated).toList();
      if (activePlayers.length <= 1) {
        session.status = SessionStatus.completed;
        session.finishedAt = DateTime.now();
      }
    } else if (rules.mode == GameMode.winCount && rules.quota != null) {
      // Si un joueur atteint le nombre de manches gagnées (quota)
      final winner = session.players.any((p) => p.score >= rules.quota!);
      if (winner) {
        session.status = SessionStatus.completed;
        session.finishedAt = DateTime.now();
      }
    }
  }

  static void undoLastRound(GameSession session) {
    if (session.history.isEmpty) return;
    
    final lastRound = session.history.removeLast();
    final rules = session.rule.value!;

    for (var player in session.players) {
      // Restore previous consecutive wins
      final prevWins = lastRound.previousConsecutiveWins.firstWhere(
        (p) => p.playerUuid == player.uuid,
        orElse: () => PlayerPoint.create(player.uuid, 0)
      );
      player.consecutiveWins = prevWins.points;

      if (player.uuid == lastRound.winnerUuid) {
        if (rules.mode == GameMode.winCount) {
          player.score -= 1;
        }
        if (lastRound.bonusRecipientUuids.contains(player.uuid)) {
          player.score -= rules.bonusValue;
        }
      } else {
        final loserPoint = lastRound.loserPoints.firstWhere(
          (lp) => lp.playerUuid == player.uuid, 
          orElse: () => PlayerPoint()
        );
        
        if (loserPoint.playerUuid != null && rules.mode == GameMode.pointsCumul) {
          player.score -= loserPoint.points;
        }

        if (lastRound.eliminatedPlayerUuids.contains(player.uuid)) {
          player.isEliminated = false;
        }
      }
    }
    
    // Update Badges after undo
    BadgeEngine.updateBadges(session);

    session.status = SessionStatus.ongoing;
    session.finishedAt = null;
  }
}
