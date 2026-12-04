import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../services/weather_exception.dart';
import '../services/weather_service.dart';
import '../utilities/constants.dart';
import 'city_search_screen.dart';
import 'weather_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final _weatherService = WeatherService();
  String? _errorMessage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather({String? city}) async {
    if (_isLoading) return;
    _isLoading = true;
    if (_errorMessage != null) {
      setState(() => _errorMessage = null);
    }

    try {
      final weather = await (city == null
          ? _weatherService.getWeatherForCurrentLocation()
          : _weatherService.getWeatherByCity(city));
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) => WeatherScreen(weather: weather, searchedCity: city),
        ),
      );
    } on WeatherException catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = error.message;
      });
    }
  }

  Future<void> _searchCity() async {
    if (_isLoading) return;
    final city = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CitySearchScreen()),
    );
    if (!mounted || city == null) return;
    await _loadWeather(city: city);
  }

  @override
  Widget build(BuildContext context) {
    final errorMessage = _errorMessage;

    return Scaffold(
      body: Center(
        child: errorMessage == null
            ? Semantics(
                label: 'Loading weather',
                child: const SpinKitDoubleBounce(color: kSunColor),
              )
            : Padding(
                padding: const EdgeInsets.all(kScreenPadding),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(errorMessage, textAlign: TextAlign.center),
                    const SizedBox(height: kGap),
                    FilledButton(
                      onPressed: _loadWeather,
                      child: const Text('Try again'),
                    ),
                    TextButton(
                      onPressed: _searchCity,
                      child: const Text('Search for a city'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
