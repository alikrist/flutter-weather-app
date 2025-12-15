import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/weather.dart';

//shows async/await (futures)

/// SERVICE / DATA LAYER (MVVM support)
/// WHY? UI should not do HTTP requests directly.
/// - Keeps code testable
/// - Keeps widgets simple
/// - ViewModel calls this service
class WeatherApi {
  /// Uses Open-Meteo (free, no API key).
  /// Two steps:
  /// 1) city -> latitude/longitude (geocoding)
  /// 2) lat/lon -> current weather
  Future<Weather> fetchWeatherForCity(String city) async {
    // STEP 1: Geocoding
    final geoUrl = Uri.parse(
      'https://geocoding-api.open-meteo.com/v1/search?name=${Uri.encodeComponent(city)}&count=1',
    );

    final geoRes = await http.get(geoUrl);
    if (geoRes.statusCode != 200) {
      throw Exception('Geocoding failed (${geoRes.statusCode})');
    }

    final geoJson = jsonDecode(geoRes.body) as Map<String, dynamic>;
    final results = geoJson['results'] as List<dynamic>?;
    if (results == null || results.isEmpty) {
      throw Exception('City not found');
    }

    final first = results.first as Map<String, dynamic>;
    final lat = (first['latitude'] as num).toDouble();
    final lon = (first['longitude'] as num).toDouble();

    // STEP 2: Weather
    final weatherUrl = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
          '?latitude=$lat&longitude=$lon'
          '&current=temperature_2m,wind_speed_10m',
    );

    final wRes = await http.get(weatherUrl);
    if (wRes.statusCode != 200) {
      throw Exception('Weather fetch failed (${wRes.statusCode})');
    }

    final wJson = jsonDecode(wRes.body) as Map<String, dynamic>;
    final current = wJson['current'] as Map<String, dynamic>;

    final temp = (current['temperature_2m'] as num).toDouble();
    final wind = (current['wind_speed_10m'] as num).toDouble();

    return Weather(city: city, temperatureC: temp, windKph: wind);
  }
}