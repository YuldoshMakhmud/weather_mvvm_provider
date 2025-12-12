import 'package:flutter/material.dart';
import 'package:obhavo/models/weather_model.dart';

class WeatherContent extends StatelessWidget {
  final WeatherModel weather;

  const WeatherContent({super.key, required this.weather});

  IconData _getWeatherIcon() {
    switch (weather.icon) {
      case 'Clear':
        return Icons.wb_sunny;
      case 'Clouds':
        return Icons.cloud;
      case 'Rain':
        return Icons.umbrella;
      case 'Drizzle':
        return Icons.grain;
      case 'Snow':
        return Icons.ac_unit;
      case 'Thunderstorm':
        return Icons.flash_on;
      default:
        return Icons.cloud;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Asosiy karta
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Column(
              children: [
                Text(
                  '${weather.cityName}, ${weather.country}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  weather.description.toUpperCase(),
                  style: const TextStyle(color: Colors.grey, fontSize: 18),
                ),
                const SizedBox(height: 32),
                Icon(_getWeatherIcon(), size: 100, color: Colors.grey),
                const SizedBox(height: 32),
                Text(
                  '${weather.temperature.round()}°C',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'His qilinishi: ${weather.feelsLike.round()}°C',
                  style: const TextStyle(color: Colors.grey, fontSize: 20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Qo'shimcha ma'lumotlar
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _buildInfoCard(Icons.air, 'Shamol', '${weather.windSpeed} m/s'),
              _buildInfoCard(
                Icons.water_drop,
                'Namlik',
                '${weather.humidity}%',
              ),
              _buildInfoCard(Icons.speed, 'Bosim', '${weather.pressure} hPa'),
              _buildInfoCard(
                Icons.visibility,
                'Ko\'rinish',
                '${(weather.visibility / 1000).toStringAsFixed(1)} km',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
