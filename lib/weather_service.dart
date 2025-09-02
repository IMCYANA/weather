import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherData {
  final String description;
  final double temperature;
  final int humidity;
  final String icon;

  WeatherData({
    required this.description,
    required this.temperature,
    required this.humidity,
    required this.icon,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      description: json['weather'][0]['description'],
      temperature: json['main']['temp'].toDouble(),
      humidity: json['main']['humidity'],
      icon: json['weather'][0]['icon'],
    );
  }
}

class WeatherService {
  final String apiKey = '4be618a0b3a27b9a4fb14107b3ad6b69';
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherData?> fetchWeather(String city) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl?q=$city&units=metric&appid=$apiKey&lang=th'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherData.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('API key ไม่ถูกต้องหรือหมดอายุแล้ว');
      } else if (response.statusCode == 404) {
        // City not found
        return null;
      } else {
        throw Exception('Failed to load weather data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching weather: $e');
      throw e;
    }
  }
}