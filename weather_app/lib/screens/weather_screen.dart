import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_data.dart';
import 'package:weather_app/services/weather_exception.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/utilities/constants.dart';
import 'package:weather_app/utilities/formatters.dart';
import 'package:weather_app/utilities/weather_visuals.dart';
import 'package:weather_app/widgets/current_weather_header.dart';
import 'package:weather_app/widgets/gradient_background.dart';
import 'package:weather_app/widgets/info_tile.dart';
import 'package:weather_app/widgets/sun_times_card.dart';
import 'package:weather_app/widgets/wind_compass.dart';

import 'city_search_screen.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key, required this.weather, this.searchedCity});
  final WeatherData weather;
  final String? searchedCity;

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _weatherService = WeatherService();
  late WeatherData _weather = widget.weather;
  // A null city means refresh should use the device's current location.
  late String? _searchedCity = widget.searchedCity;
  bool _isLoading = false;

  Future<void> _loadWeather({String? city}) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      final weather = await (city == null
          ? _weatherService.getWeatherForCurrentLocation()
          : _weatherService.getWeatherByCity(city));
      if (!mounted) return;

      setState(() {
        _weather = weather;
        _searchedCity = city;
      });
      if (kDebugMode &&
          const bool.fromEnvironment('TRACE_LOCATION') &&
          city == null) {
        debugPrint(
          '[Location] Weather screen report: ${_weather.city}, ${_weather.country}',
        );
      }
    } on WeatherException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _isLoading = false);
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
    final w = _weather;
    final visuals = weatherVisuals(w.conditionId, w.isDay);
    final scrollBehavior = ScrollConfiguration.of(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        leading: IconButton(
          tooltip: 'My location',
          icon: const Icon(CupertinoIcons.location_fill),
          onPressed: _isLoading ? null : _loadWeather,
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(CupertinoIcons.search),
            onPressed: _isLoading ? null : _searchCity,
          ),
        ],
        bottom: _isLoading
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(),
              )
            : null,
      ),
      body: GradientBackground(
        colors: visuals.colors,
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: () => _loadWeather(city: _searchedCity),
            child: ScrollConfiguration(
              behavior: scrollBehavior.copyWith(
                dragDevices: {
                  ...scrollBehavior.dragDevices,
                  PointerDeviceKind.mouse,
                },
              ),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(kScreenPadding),
                children: [
                  CurrentWeatherHeader(weather: w, icon: visuals.icon),
                  const SizedBox(height: 32.0),
                  SunTimesCard(
                    sunrise: w.toCityTime(w.sunrise),
                    sunset: w.toCityTime(w.sunset),
                  ),
                  const SizedBox(height: kGap),
                  _TileRow(
                    left: InfoTile(
                      icon: CupertinoIcons.thermometer,
                      label: 'Feels like',
                      value: '${w.feelsLike.round()}°',
                      caption: w.feelsLike < w.temperature
                          ? 'Colder than it looks'
                          : 'Similar to actual',
                    ),
                    right: InfoTile(
                      icon: CupertinoIcons.drop_fill,
                      label: 'Humidity',
                      value: '${w.humidity}%',
                      caption: w.humidity > 70 ? 'Quite humid' : 'Comfortable',
                    ),
                  ),
                  const SizedBox(height: kGap),
                  _TileRow(
                    left: InfoTile(
                      icon: CupertinoIcons.wind,
                      label: 'Wind',
                      value: '${w.windSpeed.toStringAsFixed(1)} m/s',
                      caption: 'From ${compassDirection(w.windDeg)}',
                      trailing: WindCompass(degrees: w.windDeg),
                    ),
                    right: InfoTile(
                      icon: CupertinoIcons.gauge,
                      label: 'Pressure',
                      value: '${w.pressure} hPa',
                      caption:
                          'Visibility ${(w.visibility / 1000).toStringAsFixed(1)} km',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Two tiles side by side with the same height.
class _TileRow extends StatelessWidget {
  const _TileRow({required this.left, required this.right});
  final Widget left;
  final Widget right;
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          const SizedBox(width: kGap),
          Expanded(child: right),
        ],
      ),
    );
  }
}
