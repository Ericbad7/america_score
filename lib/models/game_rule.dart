import 'package:isar/isar.dart';

part 'game_rule.g.dart';

enum GameMode {
  winCount,
  pointsCumul,
}

@collection
class GameRule {
  Id id = Isar.autoIncrement;

  late String name;
  bool isProfile = false;

  @enumerated
  GameMode mode = GameMode.pointsCumul;

  int? quota; // Points limit for elimination
  bool bonusEnabled = true;
  int bonusValue = -10;
  int consecutiveWinsThreshold = 3;
  int newPlayerPenalty = 10; // Penalty points when joining mid-game
  bool voiceEnabled = true; // Voice assistant status

  // Card values: Standard & Spades variants
  int aceValue = 11;
  int aceSpadesValue = 22;
  int card2Value = 2;
  int card2SpadesValue = 4;
  int card3Value = 3;
  int card3SpadesValue = 3;
  int card4Value = 4;
  int card4SpadesValue = 4;
  int card5Value = 5;
  int card5SpadesValue = 5;
  int card6Value = 6;
  int card6SpadesValue = 6;
  int card7Value = 7;
  int card7SpadesValue = 7;
  int card8Value = 50;
  int card8SpadesValue = 50;
  int card9Value = 9;
  int card9SpadesValue = 9;
  int card10Value = 10;
  int card10SpadesValue = 10;
  int jackValue = 11;
  int jackSpadesValue = 22;
  int queenValue = 10;
  int queenSpadesValue = 10;
  int kingValue = 10;
  int kingSpadesValue = 10;
  int jokerValue = 50;

  bool jokerEnabled = false;

  GameRule();

  GameRule.standard() {
    name = "Standard Rules";
    mode = GameMode.pointsCumul;
    quota = 500;
    bonusEnabled = true;
    bonusValue = -10;
    consecutiveWinsThreshold = 3;
    
    // Default Spades logic: some are doubled
    aceValue = 11; aceSpadesValue = 22;
    card2Value = 2; card2SpadesValue = 4;
    jackValue = 11; jackSpadesValue = 22;
    
    card3Value = 3; card3SpadesValue = 3;
    card4Value = 4; card4SpadesValue = 4;
    card5Value = 5; card5SpadesValue = 5;
    card6Value = 6; card6SpadesValue = 6;
    card7Value = 7; card7SpadesValue = 7;
    card8Value = 50; card8SpadesValue = 50;
    card9Value = 9; card9SpadesValue = 9;
    card10Value = 10; card10SpadesValue = 10;
    queenValue = 10; queenSpadesValue = 10;
    kingValue = 10; kingSpadesValue = 10;
    
    jokerValue = 50;
    jokerEnabled = false;
  }
}
