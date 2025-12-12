import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:obhavo/models/weather_model.dart';
import 'package:obhavo/services/weather_service.dart';

class WeatherViewModel extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();

  WeatherModel? _weather;
  bool _isLoading = false;
  String? _error;

  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchWeatherByCity(String city) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _weather = await _weatherService.fetchWeatherByCity(city);
      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchWeatherByCurrentLocation() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        await fetchWeatherByCity('Tashkent');
        return;
      }

      Position position = await Geolocator.getCurrentPosition();
      _weather = await _weatherService.fetchWeatherByLocation(
        position.latitude,
        position.longitude,
      );
      _error = null;
    } catch (e) {
      await fetchWeatherByCity('Tashkent');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Color getBackgroundColor() {
    if (_weather == null) return const Color(0xFF3B82F6);

    switch (_weather!.icon) {
      case 'Clear':
        return const Color(0xFFF59E0B);
      case 'Clouds':
        return const Color(0xFF6B7280);
      case 'Rain':
      case 'Drizzle':
        return const Color(0xFF3B82F6);
      case 'Snow':
        return const Color(0xFF93C5FD);
      case 'Thunderstorm':
        return const Color(0xFF8B5CF6);
      default:
        return const Color(0xFF3B82F6);
    }
  }
}
