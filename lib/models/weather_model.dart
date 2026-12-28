class WeatherModel {
  final String cityName, country, description, iconCode;
  final double temperature, feelsLike, tempMin, tempMax, windSpeed;
  final int humidity, pressure, windDegree, visibility;
  final DateTime sunrise, sunset;

  const WeatherModel({
    required this.cityName,
    required this.country,
    required this.description,
    required this.iconCode,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.windSpeed,
    required this.humidity,
    required this.pressure,
    required this.windDegree,
    required this.visibility,
    required this.sunrise,
    required this.sunset,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'];
    final wind = json['wind'];
    final sys = json['sys'];
    final weather = json['weather'][0];
    final int decalage = json['timezone'] ?? 0; // en secondes

    // Heure locale de la ville recherchée, et non celle du téléphone
    DateTime heureVille(int secondes) => DateTime.fromMillisecondsSinceEpoch(
        (secondes + decalage) * 1000,
        isUtc: true);

    return WeatherModel(
      cityName: json['name'],
      country: sys['country'] ?? '',
      description: weather['description'],
      iconCode: weather['icon'],
      temperature: (main['temp'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      tempMin: (main['temp_min'] as num).toDouble(),
      tempMax: (main['temp_max'] as num).toDouble(),
      windSpeed: (wind['speed'] as num).toDouble(),
      humidity: (main['humidity'] as num).toInt(),
      pressure: (main['pressure'] as num).toInt(),
      windDegree: (wind['deg'] as num?)?.toInt() ?? 0,
      visibility: (json['visibility'] as num?)?.toInt() ?? 0,
      sunrise: heureVille(sys['sunrise']),
      sunset: heureVille(sys['sunset']),
    );
  }
}
