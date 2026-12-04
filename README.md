# WeatherApp

A Flutter class project that displays a weather report for Busan, South Korea. The current version uses sample data, so you can run the app without an API key or location permission.

## Features

- Displays the city, local date, and local time.
- Shows the current temperature, weather description, and high and low temperatures.
- Displays sunrise and sunset side by side in the city’s local time.
- Shows feels-like temperature, humidity, wind speed and direction, pressure, and visibility.
- Uses a gradient background and reusable Flutter widgets such as `GlassCard` and `InfoTile`.

With the original sample data, the screen shows **Busan, KR**, **18°**, and **Few Clouds**.

## Run the app

With Flutter and Chrome installed, clone the repository and run:

```bash
git clone https://github.com/JiwanKoirala/WeatherApp.git
cd WeatherApp
flutter pub get
flutter run -d chrome
```

If you already have the project on your computer, open the folder containing `pubspec.yaml` and run the last two commands.

## Project structure

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | Starts the app and builds the weather screen. |
| `lib/models/weather_data.dart` | Defines a weather report and converts UTC timestamps to city time. |
| `lib/data/sample_weather.dart` | Stores the sample weather report for Busan. |
| `lib/utilities/` | Contains shared styles and functions for formatting dates, times, and wind directions. |
| `lib/widgets/` | Contains reusable components such as `GlassCard`, `GradientBackground`, and `InfoTile`. |

## Planned features

- Fetch live weather from OpenWeather.
- Use the device’s location to show nearby weather.
- Search for weather by city name.
- Pull down to refresh the current report.
- Show loading, error, and retry states.

## Author

Jiwan Koirala  
Global IT Engineering
