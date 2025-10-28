import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  // Using WeatherAPI.com - you have your API key
  static const String _apiKey = '0c6d1d09ac254aca8b5111455252610';
  static const String _baseUrl = 'https://api.weatherapi.com/v1/current.json';

  static Future<Weather?> getWeatherByLocation(double lat, double lon) async {
    try {
      final url = '$_baseUrl?key=$_apiKey&q=$lat,$lon&aqi=no';
      
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else {
        debugPrint('API Error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      debugPrint('Network Error: $e');
      return null;
    }
  }

  static Future<Weather?> getWeatherByCity(String cityName) async {
    try {
      final url = '$_baseUrl?key=$_apiKey&q=$cityName&aqi=no';
      
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else {
        debugPrint('API Error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      debugPrint('Network Error: $e');
      return null;
    }
  }
}
