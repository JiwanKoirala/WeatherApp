import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'data/sample_weather.dart';
import 'utilities/constants.dart';
import 'utilities/formatters.dart';
import 'widgets/glass_card.dart';
import 'widgets/gradient_background.dart';
import 'widgets/info_tile.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weather = sampleWeather;
    final cityTime = weather.toCityTime(DateTime.now().toUtc());
    final sunrise = weather.toCityTime(weather.sunrise);
    final sunset = weather.toCityTime(weather.sunset);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        leading: const Icon(CupertinoIcons.location_fill),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: kGap),
            child: Icon(CupertinoIcons.search),
          ),
        ],
      ),
      body: GradientBackground(
        colors: const [
          Color(0xFF58738C),
          Color(0xFF8493A4),
        ],
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(kScreenPadding),
            children: [
              // City and local time
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(CupertinoIcons.location_solid, size: 20),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '${weather.city}, ${weather.country}',
                      style: kCityTextStyle,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${formatDate(cityTime)} · ${formatTime(cityTime)}',
                textAlign: TextAlign.center,
                style: kSubtitleTextStyle,
              ),
              const SizedBox(height: 32),

              // Current weather
              const Icon(
                CupertinoIcons.cloud_fill,
                size: 96,
                color: kSunColor,
              ),
              const SizedBox(height: 8),
              Text(
                '${weather.temperature.round()}°',
                textAlign: TextAlign.center,
                style: kTemperatureTextStyle,
              ),
              const SizedBox(height: 8),
              Text(
                capitalizeWords(weather.description),
                textAlign: TextAlign.center,
                style: kDescriptionTextStyle,
              ),
              const SizedBox(height: 6),
              Text(
                'H: ${weather.tempMax.round()}°    '
                'L: ${weather.tempMin.round()}°',
                textAlign: TextAlign.center,
                style: kSubtitleTextStyle,
              ),
              const SizedBox(height: 32),

              // Sunrise and sunset
              GlassCard(
                child: Row(
                  children: [
                    Expanded(
                      child: SunTime(
                        icon: CupertinoIcons.sunrise_fill,
                        label: 'SUNRISE',
                        time: formatTime(sunrise),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 54,
                      color: Colors.white24,
                    ),
                    Expanded(
                      child: SunTime(
                        icon: CupertinoIcons.sunset_fill,
                        label: 'SUNSET',
                        time: formatTime(sunset),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: kGap),

              // Feels like and humidity
              WeatherRow(
                left: InfoTile(
                  icon: CupertinoIcons.thermometer,
                  label: 'Feels like',
                  value: '${weather.feelsLike.round()}°',
                  caption: weather.feelsLike < weather.temperature
                      ? 'Colder than it looks'
                      : 'Similar to actual',
                ),
                right: InfoTile(
                  icon: CupertinoIcons.drop_fill,
                  label: 'Humidity',
                  value: '${weather.humidity}%',
                  caption: weather.humidity > 70
                      ? 'Quite humid'
                      : 'Comfortable',
                ),
              ),
              const SizedBox(height: kGap),

              // Wind and pressure
              WeatherRow(
                left: InfoTile(
                  icon: CupertinoIcons.wind,
                  label: 'Wind',
                  value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                  caption: 'From ${compassDirection(weather.windDeg)}',
                ),
                right: InfoTile(
                  icon: CupertinoIcons.gauge,
                  label: 'Pressure',
                  value: '${weather.pressure} hPa',
                  caption: 'Visibility '
                      '${(weather.visibility / 1000).toStringAsFixed(1)} km',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SunTime extends StatelessWidget {
  const SunTime({
    super.key,
    required this.icon,
    required this.label,
    required this.time,
  });

  final IconData icon;
  final String label;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 30, color: kSunColor),
        const SizedBox(height: 6),
        Text(label, style: kCardLabelStyle),
        const SizedBox(height: 4),
        Text(
          time,
          style: kCardValueStyle.copyWith(fontSize: 18),
        ),
      ],
    );
  }
}

class WeatherRow extends StatelessWidget {
  const WeatherRow({
    super.key,
    required this.left,
    required this.right,
  });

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