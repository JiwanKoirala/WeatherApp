import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/weather_data.dart';
import '../utilities/api_key.dart';
import 'location_service.dart';
import 'weather_exception.dart';

const _traceLocation = kDebugMode && bool.fromEnvironment('TRACE_LOCATION');

class WeatherService {
  Future<WeatherData> getWeatherForCurrentLocation() async {
    final position = await LocationService().getCurrentPosition();
    if (_traceLocation) {
      debugPrint(
        '[Location] Geolocator: lat=${position.latitude.toStringAsFixed(2)}, '
        'lon=${position.longitude.toStringAsFixed(2)}',
      );
    }
    return getWeatherByLocation(position.latitude, position.longitude);
  }

  Future<WeatherData> getWeatherByLocation(double latitude, double longitude) {
    return _getWeather({
      'lat': latitude.toString(),
      'lon': longitude.toString(),
    });
  }

  Future<WeatherData> getWeatherByCity(String city) {
    return _getWeather({'q': city});
  }

  Future<WeatherData> _getWeather(Map<String, String> location) async {
    final apiKey = openWeatherApiKey.trim();
    if (apiKey.isEmpty) {
      throw const WeatherException(
        'Set your OpenWeather API key and try again.',
      );
    }

    final url = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      ...location,
      'appid': apiKey,
      'units': 'metric',
    });

    final traceCoordinates = _traceLocation && location.containsKey('lat');
    if (traceCoordinates) {
      final latitude = double.tryParse(url.queryParameters['lat'] ?? '');
      final longitude = double.tryParse(url.queryParameters['lon'] ?? '');
      debugPrint(
        '[Location] OpenWeather request: lat=${latitude?.toStringAsFixed(2)}, '
        'lon=${longitude?.toStringAsFixed(2)}',
      );
    }

    final http.Response response;
    try {
      response = await http.get(url).timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw const WeatherException('The weather request timed out. Try again.');
    } on http.ClientException {
      throw const WeatherException(
        'Could not connect to OpenWeather. Check your internet connection.',
      );
    }

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw const WeatherException('Check your OpenWeather API key.');
    }
    if (response.statusCode == 404 && location.containsKey('q')) {
      throw const WeatherException(
        'City not found. Check the spelling and try again.',
      );
    }
    if (response.statusCode != 200) {
      throw const WeatherException(
        'OpenWeather could not provide weather. Try again.',
      );
    }

    const invalidResponse = WeatherException(
      'OpenWeather returned unexpected data.',
    );
    try {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final weather = WeatherData.fromJson(json);
      if (traceCoordinates) {
        debugPrint(
          '[Location] OpenWeather returned: ${weather.city}, ${weather.country}',
        );
      }
      return weather;
    } on FormatException {
      throw invalidResponse;
    } on TypeError {
      throw invalidResponse;
    } on StateError {
      throw invalidResponse;
    }
  }
}
