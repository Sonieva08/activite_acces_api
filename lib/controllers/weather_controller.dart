import 'package:flutter/foundation.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

enum WeatherStatus { initial, loading, success, error }

class WeatherController extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherStatus _status = WeatherStatus.initial;
  WeatherModel? _weather;
  String _errorMessage = '';
  final List<String> _searchHistory = [];
  String _derniereVille = '';
  DateTime? _lastUpdate;

  WeatherStatus get status => _status;
  WeatherModel? get weather => _weather;
  String get errorMessage => _errorMessage;
  List<String> get searchHistory => List.unmodifiable(_searchHistory);
  DateTime? get lastUpdate => _lastUpdate;

  bool get isLoading => _status == WeatherStatus.loading;
  bool get hasData => _status == WeatherStatus.success;
  bool get hasError => _status == WeatherStatus.error;

  Future<void> fetchWeather(String ville) async {
    final recherche = ville.trim();
    if (recherche.isEmpty || isLoading) return;

    _derniereVille = recherche;
    _status = WeatherStatus.loading;
    notifyListeners();

    try {
      _weather = await _service.fetchWeather(recherche);
      _ajouterHistorique(_weather!.cityName);
      _lastUpdate = DateTime.now();
      _status = WeatherStatus.success;
    } catch (e) {
      _errorMessage = e.toString();
      _status = WeatherStatus.error;
    }
    notifyListeners();
  }

  // Sert au bouton « Réessayer » et à l'icône d'actualisation
  Future<void> retry() => fetchWeather(_derniereVille);

  // Garde les 5 dernières villes, sans doublon
  void _ajouterHistorique(String ville) {
    _searchHistory.remove(ville);
    _searchHistory.insert(0, ville);
    if (_searchHistory.length > 5) _searchHistory.removeLast();
  }
}
