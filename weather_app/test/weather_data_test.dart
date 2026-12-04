import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather_data.dart';

const _response = '''
{
  "name": "Busan",
  "sys": {"country": "KR", "sunrise": 1704067200, "sunset": 1704110400},
  "weather": [{"id": 801, "description": "few clouds", "icon": "02d"}],
  "main": {
    "temp": 17, "feels_like": 17.5, "temp_min": 16, "temp_max": 19.2,
    "humidity": 77, "pressure": 1016
  },
  "visibility": 10000,
  "wind": {"speed": 3.6, "deg": 320},
  "dt": 1704070800,
  "timezone": 32400
}
''';

void main() {
  test('Parses OpenWeather data and stores timestamps in UTC', () {
    final json = jsonDecode(_response) as Map<String, dynamic>;
    final weather = WeatherData.fromJson(json);

    expect(weather.city, 'Busan');
    expect(weather.country, 'KR');
    expect(weather.conditionId, 801);
    expect(weather.description, 'few clouds');
    expect(weather.iconCode, '02d');
    expect(weather.temperature, 17.0);
    expect(weather.feelsLike, 17.5);
    expect(weather.tempMin, 16.0);
    expect(weather.tempMax, 19.2);
    expect(weather.humidity, 77);
    expect(weather.pressure, 1016);
    expect(weather.visibility, 10000);
    expect(weather.windSpeed, 3.6);
    expect(weather.windDeg, 320);
    expect(weather.sunrise, DateTime.utc(2024, 1, 1));
    expect(weather.sunset, DateTime.utc(2024, 1, 1, 12));
    expect(weather.updatedAt, DateTime.utc(2024, 1, 1, 1));
    expect(weather.updatedAt.isUtc, isTrue);
    expect(weather.timezoneOffset, 32400);
  });

  test('Parses a decimal temperature and defaults missing optional fields', () {
    final json = jsonDecode(_response) as Map<String, dynamic>;
    (json['main'] as Map<String, dynamic>)['temp'] = 17.5;
    (json['sys'] as Map<String, dynamic>).remove('country');
    json
      ..remove('visibility')
      ..remove('wind')
      ..remove('timezone');

    final weather = WeatherData.fromJson(json);

    expect(weather.temperature, 17.5);
    expect(weather.country, isEmpty);
    expect(weather.visibility, 0);
    expect(weather.windSpeed, 0.0);
    expect(weather.windDeg, 0);
    expect(weather.timezoneOffset, 0);
  });
}
