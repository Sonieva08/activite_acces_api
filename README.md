# Application météo (Flutter)

Activité n° 4 du cours de développement mobile (niveau avancé), réalisée par **Sonieva Oliviera Alphonse**.

L’application recherche la météo actuelle d’une ville avec l’API OpenWeather.

## Fonctionnalités

- Recherche par nom de ville
- Température, ressenti, minimum, maximum et description
- Humidité, vitesse et direction du vent, pression et visibilité
- Heures locales de lever et de coucher du soleil
- Historique en mémoire des cinq dernières villes recherchées, sans doublon
- Messages d’erreur pour une clé invalide, une ville introuvable, une limite atteinte, un délai dépassé ou une absence de connexion
- Dégradé adapté à la météo et apparition progressive des données

## Technologies

- Flutter (SDK `>= 3.47.0`)
- Dart (`>= 3.14.2 < 4.0.0`)
- `material_ui`, `http`, `provider`, `intl` et `flutter_animate`

## Architecture

Le projet suit une organisation inspirée du MVC, avec `Provider` pour la gestion de l’état :

```text
lib/
├── main.dart                              # Point d’entrée
├── models/weather_model.dart              # Modèle des données de l’API
├── views/weather_view.dart                # Interface principale
├── controllers/weather_controller.dart    # État et logique de présentation
├── services/weather_service.dart          # Appels HTTP vers OpenWeather
├── utils/weather_utils.dart               # Formatage et présentation
└── widgets/weather_widgets.dart            # Widgets réutilisables
```

## Installation et lancement

Depuis le dossier `activite_acces_api` :

1. Installer les dépendances :

   ```bash
   flutter pub get
   ```

2. Créer un compte sur [OpenWeather](https://openweathermap.org), puis générer une clé API.

3. Lancer l’application en fournissant la clé au moment de la compilation :

   ```bash
   flutter run --dart-define=OWM_KEY=VOTRE_CLE_API
   ```

La clé n’est pas enregistrée dans le dépôt. Ne la publiez pas dans le code ni dans un fichier versionné. Une nouvelle clé OpenWeather peut prendre jusqu’à deux heures avant d’être active.

## Vérifications

```bash
flutter analyze
```

Le projet ne contient actuellement aucun fichier de test dans `test/`. La commande suivante peut néanmoins être utilisée lorsqu’un test sera ajouté :

```bash
flutter test
```
