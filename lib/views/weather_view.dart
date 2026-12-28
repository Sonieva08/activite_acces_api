import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../controllers/weather_controller.dart';
import '../models/weather_model.dart';
import '../utils/weather_utils.dart';
import '../widgets/weather_widgets.dart';

const _blanc = TextStyle(color: Colors.white);

class WeatherView extends StatefulWidget {
  const WeatherView({super.key});

  @override
  State<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends State<WeatherView>
    with TickerProviderStateMixin {
  final _champ = TextEditingController();
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;
  late final WeatherController _meteo;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _meteo = context.read<WeatherController>()..addListener(_surChangement);
  }

  void _surChangement() {
    if (_meteo.hasData) _fadeController.forward(from: 0);
  }

  @override
  void dispose() {
    _meteo.removeListener(_surChangement);
    _fadeController.dispose();
    _champ.dispose();
    super.dispose();
  }

  void _rechercher(String ville) {
    FocusScope.of(context).unfocus();
    _meteo.fetchWeather(ville);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherController>(
      builder: (context, meteo, _) => Scaffold(
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: WeatherUtils.getGradientColors(
                  meteo.hasData ? meteo.weather!.iconCode : ''),
            ),
          ),
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    const Icon(Icons.wb_sunny, color: Colors.white),
                    const SizedBox(width: 8),
                    Text('Application Météo',
                        style: _blanc.copyWith(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    if (meteo.hasData)
                      IconButton(
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        onPressed: meteo.retry,
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                WeatherSearchBar(
                  controller: _champ,
                  onSearch: _rechercher,
                  suggestions: meteo.searchHistory,
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed:
                      meteo.isLoading ? null : () => _rechercher(_champ.text),
                  icon: const Icon(Icons.search),
                  label: const Text('Obtenir la météo'),
                ),
                const SizedBox(height: 16),
                switch (meteo.status) {
                  WeatherStatus.initial => const SizedBox(
                      height: 320, child: WeatherInitialWidget()),
                  WeatherStatus.loading => const SizedBox(
                      height: 320, child: WeatherLoadingWidget()),
                  WeatherStatus.error => SizedBox(
                      height: 320,
                      child: WeatherErrorWidget(
                          message: meteo.errorMessage, onRetry: meteo.retry),
                    ),
                  WeatherStatus.success => FadeTransition(
                      opacity: _fadeAnimation,
                      child: _WeatherDataView(
                          meteo: meteo.weather!, maj: meteo.lastUpdate!),
                    ),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WeatherDataView extends StatelessWidget {
  final WeatherModel meteo;
  final DateTime maj;

  const _WeatherDataView({required this.meteo, required this.maj});

  @override
  Widget build(BuildContext context) {
    const temp = WeatherUtils.formatTemp;
    const heure = WeatherUtils.formatTime;

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: carteVerre(),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on, color: Colors.white),
                  Flexible(
                    child: Text('${meteo.cityName}, ${meteo.country}',
                        style: _blanc.copyWith(fontSize: 22)),
                  ),
                ],
              ),
              Text(
                  'Mis à jour : ${WeatherUtils.formatDate(maj)} à ${heure(maj)}',
                  textAlign: TextAlign.center,
                  style: _blanc.copyWith(fontSize: 12)),
              Text(
                  '${WeatherUtils.getWeatherEmoji(meteo.iconCode)} ${temp(meteo.temperature)}',
                  style: _blanc.copyWith(fontSize: 56)),
              Text('Ressenti ${temp(meteo.feelsLike)}', style: _blanc),
              Text(WeatherUtils.capitalize(meteo.description), style: _blanc),
              const SizedBox(height: 8),
              Text(
                  'Min ${temp(meteo.tempMin)}   Max ${temp(meteo.tempMax)}',
                  style: _blanc),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            WeatherDetailCard(
                icon: Icons.water_drop,
                label: 'Humidité',
                value: '${meteo.humidity} %',
                iconColor: Colors.lightBlueAccent),
            WeatherDetailCard(
                icon: Icons.air,
                label: 'Vent',
                value:
                    '${meteo.windSpeed} m/s ${WeatherUtils.windDirection(meteo.windDegree)}',
                iconColor: Colors.greenAccent),
            WeatherDetailCard(
                icon: Icons.compress,
                label: 'Pression',
                value: '${meteo.pressure} hPa',
                iconColor: Colors.purpleAccent),
            WeatherDetailCard(
                icon: Icons.visibility,
                label: 'Visibilité',
                value: '${(meteo.visibility / 1000).toStringAsFixed(1)} km',
                iconColor: Colors.amberAccent),
            WeatherDetailCard(
                icon: Icons.wb_twilight,
                label: 'Lever du soleil',
                value: heure(meteo.sunrise),
                iconColor: Colors.orangeAccent),
            WeatherDetailCard(
                icon: Icons.nights_stay,
                label: 'Coucher du soleil',
                value: heure(meteo.sunset),
                iconColor: Colors.white),
          ],
        ).animate().slideY(begin: 0.15, duration: 500.ms),
      ],
    );
  }
}
