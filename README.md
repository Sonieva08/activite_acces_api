# Application Météo (Flutter)

Activité n°4 du cours Développement Mobile (niveau approfondi).
Réalisée par **Sonieva Oliviera Alphonse**.

L'application affiche la météo en temps réel d'une ville grâce à l'API OpenWeather.

## Fonctionnalités

- Recherche par nom de ville
- Température, ressenti, minimum, maximum et description
- Humidité, vent, pression et visibilité
- Heures de lever et de coucher du soleil à l'heure locale de la ville
- Historique des 5 dernières villes recherchées
- Messages d'erreur : clé invalide, ville introuvable, limite atteinte et absence de connexion
- Fond en dégradé qui change selon la météo et apparition des données en fondu

## Technologies

Flutter 3, Dart 3, `http`, `provider`, `intl` et `flutter_animate`.

## Architecture (MVC)

```text
lib/
├── main.dart
├── models/weather_model.dart             # Données de l'API
├── views/weather_view.dart               # Interface
├── controllers/weather_controller.dart   # État et logique
├── services/weather_service.dart         # Appels HTTP
├── utils/weather_utils.dart              # Formatage
└── widgets/weather_widgets.dart          # Widgets réutilisables
```

## Installation et lancement

1. Cloner le dépôt et ouvrir le dossier du projet.
2. Créer un compte sur [OpenWeather](https://openweathermap.org) et obtenir une clé API.
3. Installer les dépendances :

   ```bash
   flutter pub get
   ```

4. Lancer l'application en passant la clé API au démarrage (remplacer `VOTRE_CLE_API`) :

   ```bash
   flutter run --dart-define=OWM_KEY=VOTRE_CLE_API
   ```

La clé n'est pas enregistrée dans le dépôt. Ne la publiez pas dans le code ou dans un fichier versionné. Une nouvelle clé peut mettre jusqu'à 2 heures à s'activer.

## Vérifications

```bash
flutter analyze
flutter test
```
