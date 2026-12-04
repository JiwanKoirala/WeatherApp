import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/data/sample_weather.dart';
import 'package:weather_app/screens/weather_screen.dart';

void main() {
  testWidgets('Weather screen displays the supplied sample weather', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: WeatherScreen(weather: sampleWeather)),
    );

    expect(find.text('Busan, KR'), findsOneWidget);
    expect(find.text('18°'), findsOneWidget);
    expect(find.byTooltip('My location'), findsOneWidget);
    expect(find.byTooltip('Search'), findsOneWidget);
  });
}
