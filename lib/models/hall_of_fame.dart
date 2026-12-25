import 'package:isar/isar.dart';

part 'hall_of_fame.g.dart';

@collection
class HallOfFame {
  Id id = 0; // Singleton

  // Record: Plus gros score encaissé en un round
  int maxPointsInOneRound = 0;
  String? maxPointsPlayerName;
  DateTime? maxPointsDate;

  // Record: Match le plus long
  int longestMatchRounds = 0;
  DateTime? longestMatchDate;

  // Record: L'invincible (Victoires consécutives historiques)
  int maxConsecutiveWinsAllTime = 0;
  String? invinciblePlayerName;
  DateTime? invincibleDate;

  // Record: Le survivant (Gagné à 1 point du quota)
  // On stocke le nom du dernier survivant ayant réalisé l'exploit
  String? lastSurvivorName;
  DateTime? lastSurvivorDate;

  HallOfFame();
}
