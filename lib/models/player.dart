import 'package:isar/isar.dart';

part 'player.g.dart';

@collection
class Player {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  String? uuid;

  late String name;
  int score = 0;
  int consecutiveWins = 0;
  bool isEliminated = false;
  int order = 0;
  List<String> currentBadges = []; // List of badge IDs or names

  Player();

  Player.create({
    required this.uuid,
    required this.name,
    this.score = 0,
    this.consecutiveWins = 0,
    this.isEliminated = false,
    this.order = 0,
  });
}
