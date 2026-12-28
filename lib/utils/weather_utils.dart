import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class WeatherUtils {
  WeatherUtils._();

  static List<Color> getGradientColors(String iconCode) {
    // Nuit : bleu marine très foncé
    if (iconCode.endsWith('n')) {
      return const [Color(0xFF0B1026), Color(0xFF1F2A52)];
    }
    return switch (iconCode.replaceAll('d', '')) {
      '01' || '02' => const [Color(0xFF2F6FCB), Color(0xFF6DB3F2)],
      '03' || '04' || '50' => const [Color(0xFF546E7A), Color(0xFF90A4AE)],
      '09' || '10' || '11' => const [Color(0xFF1A2A6C), Color(0xFF3F5E96)],
      '13' => const [Color(0xFF5C7C99), Color(0xFFA9C1D9)],
      _ => const [Color(0xFF2F6FCB), Color(0xFF5C9DEB)],
    };
  }

  static String getWeatherEmoji(String iconCode) {
    return switch (iconCode.substring(0, 2)) {
      '01' => iconCode.endsWith('n') ? '🌙' : '☀️',
      '02' => '⛅',
      '03' || '04' => '☁️',
      '09' => '🌧️',
      '10' => '🌦️',
      '11' => '⛈️',
      '13' => '❄️',
      '50' => '🌫️',
      _ => '🌍',
    };
  }

  static String formatTemp(double temp) => '${temp.round()}°C';

  static String formatTime(DateTime dt) => DateFormat('HH:mm').format(dt);

  static String formatDate(DateTime dt) =>
      DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(dt);

  static String capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  static String windDirection(int degres) {
    const directions = ['N', 'NE', 'E', 'SE', 'S', 'SO', 'O', 'NO'];
    return directions[((degres + 22.5) ~/ 45) % 8];
  }
}
