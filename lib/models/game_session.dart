import 'package:isar/isar.dart';
import 'player.dart';
import 'game_rule.dart';
import 'round.dart';

part 'game_session.g.dart';

enum SessionStatus {
  ongoing,
  completed,
}

@collection
class GameSession {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  String? uuid;

  final players = IsarLinks<Player>();
  final rule = IsarLink<GameRule>();

  List<Round> history = [];

  @enumerated
  SessionStatus status = SessionStatus.ongoing;

  DateTime startedAt = DateTime.now();
  DateTime? finishedAt;

  GameSession();
}
