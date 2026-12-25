# America Score

Application Flutter de gestion de scores pour le jeu de cartes **America** (Togo), avec suivi des manches, statistiques et partage de résultats.

## Fonctionnalités

- Configuration de partie : joueurs, quota de points et mode de jeu (points cumulés ou manches)
- Saisie des points par manche avec calcul automatique du score et des badges
- Tableau de bord de partie, historique et statistiques globales
- Partage du score sous forme de carte image
- Synthèse vocale des annonces via `flutter_tts`
- Stockage local persistant avec Isar

## Prérequis

- Flutter SDK (`^3.9.0` / Dart 3)
- Android Studio / Xcode selon la plateforme cible

## Installation

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Génération des modèles Isar

Les classes `*.g.dart` sont générées par `isar_generator` :

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Build de production

```bash
flutter build apk --release
flutter build ios --release
```
