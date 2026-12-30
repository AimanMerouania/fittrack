# FitTrack

[![Tests](https://github.com/AimanMerouania/fittrack/actions/workflows/tests.yml/badge.svg)](https://github.com/AimanMerouania/fittrack/actions/workflows/tests.yml)

Application de suivi d'entraînement sportif, développée avec Flutter. Projet d'études réalisé en binôme par Aiman Merouania et Youssef Abdelmoumene (décembre 2025).

*Captures réalisées avec les données de démonstration.*

| Accueil | Programmes | Calendrier | Statistiques |
| :---: | :---: | :---: | :---: |
| <img src="docs/captures/accueil.png" width="190" alt="Accueil avec la barre d'expérience"> | <img src="docs/captures/programmes.png" width="190" alt="Liste des programmes"> | <img src="docs/captures/calendrier.png" width="190" alt="Calendrier des séances"> | <img src="docs/captures/stats.png" width="190" alt="Graphiques de progression"> |

## Fonctionnalités

- Bibliothèque d'exercices avec recherche et vidéos de démonstration
- Création et modification de programmes
- Séance active avec chronomètre et minuteur de repos
- Calendrier pour planifier les séances et suivre les jours d'affilée
- Statistiques : séances de la semaine et répartition par muscle
- Points d'expérience : 150 XP par séance, et un seuil qui augmente de 20 % à chaque niveau

## Limites actuelles

- Les données restent en mémoire : elles sont perdues à la fermeture de l'application. Un stockage SQLite est écrit, mais pas encore branché.
- Sans configuration Firebase, la connexion est une démonstration : n'importe quel e-mail convient.
- L'écran d'inscription n'est pas terminé.
- Les préférences de la page Profil (mode sombre, notifications, langue) ne sont pas encore actives.
- L'application est vérifiée dans le navigateur, pas sur Android ni iOS.

## Architecture

Le code est organisé par fonctionnalité (`lib/features/`). Les principales suivent trois couches :

- `domain` : les entités et les interfaces des repositories
- `data` : leurs implémentations (démonstration, SQLite, Firebase)
- `presentation` : les pages et la gestion d'état avec BLoC / Cubit

Les pages dépendent des interfaces. On change donc de source de données dans `lib/main.dart`, sans toucher aux écrans.

Bibliothèques principales : `flutter_bloc`, `fl_chart`, `table_calendar`, `flutter_animate`, `firebase_auth`.

## Lancer le projet

Il faut Flutter (projet vérifié avec la version 3.38) et Chrome.

```bash
flutter pub get
flutter run -d chrome
```

### Avec Firebase (facultatif)

1. Créer un projet Firebase, y ajouter une application Web et activer la connexion par e-mail.
2. Copier `firebase.example.json` vers `firebase.json` et le remplir. Ce fichier n'est pas suivi par Git.
3. Lancer :

```bash
flutter run -d chrome --dart-define-from-file=firebase.json
```

## Tests

```bash
flutter test
```

Ils couvrent le premier lancement, l'accès à la connexion, le calcul des niveaux, les jours d'affilée et les chiffres du profil. À chaque envoi sur GitHub, le workflow `Tests` les relance.

## Documentation

[Rapport du projet (PDF)](docs/rapport-fittrack.pdf), rédigé en décembre 2025.
