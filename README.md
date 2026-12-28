# Application Météo Flutter (`activite_acces_api`)

Application Flutter développée selon l'architecture **MVC + Provider** pour consulter les prévisions météorologiques en temps réel via l'API **OpenWeatherMap**.

## Architecture (`lib/`)

```text
lib/
├── main.dart                          # Point d'entrée, locales fr_FR, orientation, Provider
├── models/weather_model.dart          # Modèle WeatherModel et parsing JSON (fromJson + timezone)
├── services/weather_service.dart      # Appels HTTP OpenWeather & gestion d'erreurs (401, 404, 429, réseau)
├── controllers/weather_controller.dart # État MVC (ChangeNotifier), historique des 5 dernières villes
├── views/weather_view.dart            # Interface principale, dégradé animé, FadeTransition
├── widgets/weather_widgets.dart       # Widgets réutilisables (recherche, cartes, états initial/chargement/erreur)
└── utils/weather_utils.dart           # Formatage des températures/dates/heures, emojis, dégradés, direction du vent
```

## Installation et lancement

1. Installer les dépendances :
   ```bash
   flutter pub get
   ```

2. Lancer l'application en fournissant votre clé API OpenWeather via `--dart-define` (la clé n'est **pas** codée en dur dans le dépôt) :
   ```bash
   flutter run --dart-define=OWM_KEY=votre_cle
   ```

> **Important :** Sans le paramètre `--dart-define=OWM_KEY=votre_cle`, toute recherche affichera l'erreur *« Clé API invalide. Vérifiez votre configuration. »*.

## Fonctionnalités

- Recherche de météo par nom de ville (en français, unités métriques)
- Historique des 5 dernières villes recherchées (sans doublon) sous forme de chips cliquables
- Bouton d'actualisation et bouton « Réessayer » en cas d'erreur
- Heures de lever et coucher du soleil converties à l'heure **locale de la ville recherchée** grâce au champ `timezone`
- Dégradé dynamique animé (`AnimatedContainer`) selon la météo et le cycle jour/nuit
- Animation d'apparition en fondu (`FadeTransition`) lors de l'affichage des données
- Gestion complète des erreurs : 401, 404, 429, autres codes HTTP, timeout, erreur réseau

## Vérifications

```bash
flutter analyze
flutter test
```
