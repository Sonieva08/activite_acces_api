import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherException implements Exception {
  final String message;
  const WeatherException(this.message);

  @override
  String toString() => message;
}

class WeatherService {
  static const String _apiKey =
      String.fromEnvironment('OWM_KEY', defaultValue: '');

  Future<WeatherModel> fetchWeather(String ville) async {
    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': ville,
      'appid': _apiKey,
      'units': 'metric',
      'lang': 'fr',
    });

    try {
      final response =
          await http.get(uri).timeout(const Duration(seconds: 10));

      switch (response.statusCode) {
        case 200:
          return WeatherModel.fromJson(jsonDecode(response.body));
        case 401:
          throw const WeatherException(
              'Clé API invalide. Vérifiez votre configuration.');
        case 404:
          throw WeatherException(
              'Ville "$ville" introuvable. Vérifiez l\'orthographe.');
        case 429:
          throw const WeatherException(
              'Limite de requêtes atteinte. Réessayez plus tard.');
        default:
          throw WeatherException('Erreur serveur (${response.statusCode}).');
      }
    } on WeatherException {
      rethrow;
    } on TimeoutException {
      throw const WeatherException('Le serveur met trop de temps à répondre.');
    } on http.ClientException {
      throw const WeatherException(
          'Pas de connexion. Vérifiez votre réseau.');
    } catch (_) {
      throw const WeatherException('Une erreur inattendue est survenue.');
    }
  }
}
