import 'package:isar/isar.dart';

part 'global_stat.g.dart';

@collection
class GlobalStat {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String playerName;

  int totalSessions = 0;
  int totalWins = 0;
  int totalRoundsWon = 0;
  int totalPoints = 0;
  int maxConsecutiveWins = 0;
  int timesEliminated = 0;
  int secondPlaceFinishes = 0; // "L'Éternel Second"
  int hugeRoundsIntake = 0; // Rounds where player got > 50 points (Joker/8 Magnet)
  int bestComebackScore = 0; // Most points recovered in a single session (start vs end rank)

  DateTime lastPlayed = DateTime.now();

  GlobalStat();

  GlobalStat.init(this.playerName);

  double get winRate => totalSessions == 0 ? 0 : totalWins / totalSessions;
  double get avgPointsPerSession => totalSessions == 0 ? 0 : totalPoints / totalSessions;
}
