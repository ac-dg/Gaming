import 'package:flutter/material.dart';
import 'package:gaming/models/weather_model.dart';
import 'package:gaming/services/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _weatherService = WeatherService('10e8bf0cef40ac94d16f23393a11bec6');
  Weather? _weather;
  bool _isLoading = true;

  _fetchWeather() async {
    String cityName = await _weatherService.getCurrentCity();

    try {
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Get weather icon based on condition
  IconData _getWeatherIcon(String? mainCondition) {
    if (mainCondition == null) return Icons.wb_sunny;

    switch (mainCondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return Icons.cloud;
      case 'rain':
      case 'drizzle':
        return Icons.water_drop;
      case 'thunderstorm':
        return Icons.thunderstorm;
      case 'snow':
        return Icons.ac_unit;
      case 'clear':
        return Icons.wb_sunny;
      default:
        return Icons.wb_sunny;
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_isLoading)
            const CircularProgressIndicator()
          else ...[
            Icon(
              _getWeatherIcon(_weather?.mainCondition),
              size: 200,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            Text(
              '${_weather?.temperature.round()}°C',
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text(
              _weather?.cityName ?? "Unknown location",
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            if (_weather?.mainCondition != null)
              Text(
                _weather!.mainCondition,
                style: TextStyle(fontSize: 20, color: Colors.grey[600]),
              ),
          ],
        ],
      ),
    );
  }
}
