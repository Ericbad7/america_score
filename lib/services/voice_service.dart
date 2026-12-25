import 'package:flutter_tts/flutter_tts.dart';
import '../models/game_session.dart';
import '../models/game_rule.dart';

class VoiceService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _enabled = true;

  VoiceService() {
    _initTts();
  }

  Future<void> _initTts() async {
    await _flutterTts.setLanguage("fr-FR");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
  }

  void setEnabled(bool value) {
    _enabled = value;
  }

  Future<void> speak(String text) async {
    if (!_enabled) return;
    await _flutterTts.speak(text);
  }

  Future<void> announceRoundResult(GameSession session) async {
    if (!_enabled || session.history.isEmpty) return;

    final lastRound = session.history.last;
    final winnerUuid = lastRound.winnerUuid;
    final winner = session.players.firstWhere((p) => p.uuid == winnerUuid);

    String announcement = "Félicitations à ${winner.name} pour cette victoire ! ";

    // Bonus warning
    final threshold = session.rule.value?.consecutiveWinsThreshold ?? 3;
    if (winner.consecutiveWins > 0 && winner.consecutiveWins % threshold == threshold - 1) {
      final bonusVal = session.rule.value?.bonusValue ?? -10;
      announcement += "ATTENTION : Bonus de $bonusVal au prochain round ! ";
    }

    if (lastRound.eliminatedPlayerUuids.isNotEmpty) {
      for (var uuid in lastRound.eliminatedPlayerUuids) {
        final player = session.players.firstWhere((p) => p.uuid == uuid);
        announcement += "${player.name} est éliminé de la partie. ";
      }
    }

    // Check for new leader
    final sortedPlayers = session.players.toList();
    sortedPlayers.sort((a, b) {
      if (a.isEliminated && !b.isEliminated) return 1;
      if (!a.isEliminated && b.isEliminated) return -1;
      if (session.rule.value?.mode == GameMode.winCount) {
        return b.score.compareTo(a.score);
      }
      return a.score.compareTo(b.score);
    });

    if (sortedPlayers.isNotEmpty && sortedPlayers.first.uuid == winnerUuid) {
      announcement += "${winner.name} prend la tête de la partie ! ";
    }

    // Warning for others
    final quota = session.rule.value?.quota;
    if (quota != null) {
      final criticalPlayers = session.players.where((p) => !p.isEliminated && (quota - p.score) <= 20 && p.uuid != winnerUuid).toList();
      if (criticalPlayers.isNotEmpty) {
        announcement += "Attention : ${criticalPlayers.map((p) => p.name).join(", ")} sont en danger d'élimination !";
      }
    }

    await speak(announcement);
  }

  Future<void> announceGameFinished(GameSession session) async {
    if (!_enabled) return;
    
    final winner = session.players.where((p) => !p.isEliminated).firstOrNull ?? 
                   session.players.reduce((a, b) => a.score < b.score ? a : b);
                   
    await speak("La partie est terminée ! Le grand vainqueur est ${winner.name}. Bravo à tous les joueurs !");
  }
}
