import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import 'weather_exception.dart';

class LocationService {
  static const _locationTimeout = Duration(seconds: 20);

  Future<Position> getCurrentPosition() async {
    try {
      if (!kIsWeb) {
        await _checkLocationPermission();
      }

      // The browser prompts for permission when it receives this request.
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(timeLimit: _locationTimeout),
      ).timeout(_locationTimeout);
    } on LocationServiceDisabledException {
      throw const WeatherException('Turn on location services and try again.');
    } on PermissionDeniedException {
      throw const WeatherException(
        'Allow location access in settings and try again.',
      );
    } on TimeoutException {
      throw const WeatherException(
        'Getting your location timed out. Try again.',
      );
    } on WeatherException {
      rethrow;
    } on Exception {
      throw const WeatherException('Could not get your location. Try again.');
    }
  }

  Future<void> _checkLocationPermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const WeatherException('Turn on location services and try again.');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw const WeatherException('Location permission was denied.');
    }
    if (permission == LocationPermission.deniedForever) {
      throw const WeatherException(
        'Allow location access in settings and try again.',
      );
    }
  }
}
