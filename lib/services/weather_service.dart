import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:obhavo/models/weather_model.dart';

class WeatherService {
  static const String apiKey = '5a06e437057b442dc2070fbd9ec1a59f';
  static const String baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherModel> fetchWeatherByCity(String city) async {
    final response = await http.get(
      Uri.parse('$baseUrl?q=$city&units=metric&appid=$apiKey'),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Shahar topilmadi');
    }
  }

  Future<WeatherModel> fetchWeatherByLocation(double lat, double lon) async {
    final response = await http.get(
      Uri.parse('$baseUrl?lat=$lat&lon=$lon&units=metric&appid=$apiKey'),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Obhavo ma\'lumotlarini yuklashda xatolik');
    }
  }
}
