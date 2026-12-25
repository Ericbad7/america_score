import 'package:isar/isar.dart';

part 'round.g.dart';

@embedded
class PlayerPoint {
  String? playerUuid;
  int points = 0;

  PlayerPoint();
  PlayerPoint.create(this.playerUuid, this.points);
}

@embedded
class Round {
  int roundNumber = 0;
  String? winnerUuid;
  List<PlayerPoint> loserPoints = [];
  List<PlayerPoint> previousConsecutiveWins = [];
  List<String> bonusRecipientUuids = [];
  List<String> eliminatedPlayerUuids = [];
  DateTime timestamp = DateTime.now();

  Round();
}
