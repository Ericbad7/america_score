import 'package:isar/isar.dart';
import 'game_rule.dart';

part 'app_settings.g.dart';

@collection
class AppSettings {
  Id id = 0; 

  bool voiceEnabled = true;
  bool hapticsEnabled = true;
  String language = 'fr';
  
  // Défauts globaux pour les nouvelles parties
  @enumerated
  GameMode defaultMode = GameMode.pointsCumul;
  int? defaultQuota = 100;
  bool defaultBonusEnabled = true;
  int defaultBonusValue = -10;
  int defaultConsecutiveWinsThreshold = 3;
  int defaultNewPlayerPenalty = 10;

  // Valeurs de cartes par défaut
  int aceValue = 11;
  int aceSpadesValue = 11;
  int jackValue = 10;
  int jackSpadesValue = 10;
  int queenValue = 10;
  int queenSpadesValue = 10;
  int kingValue = 10;
  int kingSpadesValue = 10;
  int card2Value = 2;
  int card2SpadesValue = 2;
  int card8Value = 50;
  int card8SpadesValue = 50;
  int jokerValue = 50;
  bool jokerEnabled = false;

  AppSettings();

  // Méthode pour convertir ces réglages en un objet GameRule
  GameRule toGameRule() {
    return GameRule()
      ..name = "Réglages Globaux"
      ..mode = defaultMode
      ..quota = defaultQuota
      ..bonusEnabled = defaultBonusEnabled
      ..bonusValue = defaultBonusValue
      ..consecutiveWinsThreshold = defaultConsecutiveWinsThreshold
      ..newPlayerPenalty = defaultNewPlayerPenalty
      ..aceValue = aceValue
      ..aceSpadesValue = aceSpadesValue
      ..jackValue = jackValue
      ..jackSpadesValue = jackSpadesValue
      ..queenValue = queenValue
      ..queenSpadesValue = queenSpadesValue
      ..kingValue = kingValue
      ..kingSpadesValue = kingSpadesValue
      ..card2Value = card2Value
      ..card2SpadesValue = card2SpadesValue
      ..card8Value = card8Value
      ..card8SpadesValue = card8SpadesValue
      ..jokerValue = jokerValue
      ..jokerEnabled = jokerEnabled
      ..voiceEnabled = voiceEnabled;
  }
}
