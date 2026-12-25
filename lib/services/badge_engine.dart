import '../models/game_session.dart';
import '../models/player.dart';
import '../models/game_rule.dart';

class BadgeEngine {
  static const String phoenix = "PHOENIX";
  static const String fire = "FIRE";
  static const String bourreau = "BOURREAU";
  static const String stratege = "STRATEGE";

  static void updateBadges(GameSession session) {
    final rules = session.rule.value;
    if (rules == null) return;

    final players = session.players.toList();
    final quota = rules.quota;

    // Reset badges for everyone to recalculate
    for (var player in players) {
      player.currentBadges = [];
    }

    // 1. Badge "FIRE" (Série de Feu) - Au moins 3 victoires consécutives
    for (var player in players) {
      if (player.consecutiveWins >= 3) {
        final updatedBadges = player.currentBadges.toList();
        updatedBadges.add(fire);
        player.currentBadges = updatedBadges;
      }
    }

    // 2. Badge "PHOENIX" - Est revenu d'un score critique (proche élimination)
    if (quota != null) {
      for (var player in players) {
        if (!player.isEliminated) {
          // Si le joueur a gagné un round et qu'il était au-dessus de 90% du quota
          final rounds = session.history.where((r) => r.winnerUuid == player.uuid);
          if (rounds.isNotEmpty) {
             if (player.score > (quota * 0.9)) {
               final updatedBadges = player.currentBadges.toList();
               updatedBadges.add(phoenix);
               player.currentBadges = updatedBadges;
             }
          }
        }
      }
    }

    // 3. Badge "BOURREAU" - A éliminé le plus de personnes dans cette session
    if (session.history.isNotEmpty) {
      Map<String, int> eliminationsCount = {};
      for (var round in session.history) {
        final winner = round.winnerUuid;
        if (round.eliminatedPlayerUuids.isNotEmpty && winner != null) {
          eliminationsCount[winner] = (eliminationsCount[winner] ?? 0) + round.eliminatedPlayerUuids.length;
        }
      }

      if (eliminationsCount.isNotEmpty) {
        final maxElims = eliminationsCount.values.reduce((a, b) => a > b ? a : b);
        if (maxElims > 0) {
          eliminationsCount.forEach((uuid, count) {
            if (count == maxElims) {
              final player = players.firstWhere((p) => p.uuid == uuid);
              final updatedBadges = player.currentBadges.toList();
              updatedBadges.add(bourreau);
              player.currentBadges = updatedBadges;
            }
          });
        }
      }
    }

    // 4. Badge "STRATEGE" - Celui qui a le score le plus bas (parmi les non éliminés)
    if (rules.mode == GameMode.pointsCumul) {
      final activePlayers = players.where((p) => !p.isEliminated).toList();
      if (activePlayers.length > 1) {
        final minScore = activePlayers.map((p) => p.score).reduce((a, b) => a < b ? a : b);
        for (var p in activePlayers) {
          if (p.score == minScore) {
            final updatedBadges = p.currentBadges.toList();
            updatedBadges.add(stratege);
            p.currentBadges = updatedBadges;
          }
        }
      }
    }
  }

  static BadgeInfo getBadgeInfo(String badgeId) {
    switch (badgeId) {
      case fire:
        return const BadgeInfo(
          name: "Série de Feu",
          icon: "🔥",
          description: "Au moins 3 victoires de suite",
          color: 0xFFFFD100, // Yellow
        );
      case phoenix:
        return const BadgeInfo(
          name: "Phénix",
          icon: "🐦‍🔥",
          description: "Ressuscité du bord de l'élimination",
          color: 0xFFD21034, // Red
        );
      case bourreau:
        return const BadgeInfo(
          name: "Bourreau",
          icon: "⚔️",
          description: "A éliminé le plus d'adversaires",
          color: 0xFF800080, // Purple
        );
      case stratege:
        return const BadgeInfo(
          name: "Stratège",
          icon: "🧠",
          description: "Le score le plus bas de la table",
          color: 0xFF006D3E, // Green
        );
      default:
        return const BadgeInfo(name: "Inconnu", icon: "?", description: "", color: 0xFF808080);
    }
  }
}

class BadgeInfo {
  final String name;
  final String icon;
  final String description;
  final int color;

  const BadgeInfo({
    required this.name,
    required this.icon,
    required this.description,
    required this.color,
  });
}
