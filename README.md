# WeatherApp

A Flutter weather app that uses OpenWeather to show current conditions for your location or a city you search for. Built as a Mobile App Design class project at the University.

## Features

- **My location** requests location permission and loads the weather for the device’s coordinates.
- **City search** accepts a city name such as `Busan` or a city and country code such as `Hanoi,VN`. Search is also available if location access is denied.
- **Weather details** include temperature, feels-like temperature, high and low temperatures, humidity, wind speed and direction, pressure, and visibility.
- **Local times** show sunrise, sunset, and the last weather update in the selected city’s time zone.
- **Weather visuals** change the icon and background gradient based on the conditions and whether it is day or night.
- **Pull-to-refresh** updates the current report. If a search or refresh fails, the app keeps the last successful report visible and displays an error message.

## Run locally

You need the Flutter SDK, Chrome or an iOS simulator, and an [OpenWeather API key](https://home.openweathermap.org/api_keys).

### 1. Clone the project

```bash
git clone https://github.com/JiwanKoirala/WeatherApp.git
cd WeatherApp/weather_app
flutter pub get
```

If you already have the project open, run `flutter pub get` from the folder containing `pubspec.yaml`.

### 2. Configure your API key

Create `lib/utilities/api_key.dart` inside the Flutter project and add:

```dart
const String openWeatherApiKey = 'YOUR_OPENWEATHER_API_KEY';
```

Replace the placeholder with your own key. Keep this file in `.gitignore` so your key stays out of GitHub.

### 3. Start the app

```bash
flutter run -d chrome
```

Allow location access when prompted, or choose **Search for a city**. To run on an iPhone simulator, start the simulator and select it as the target device in VS Code.

## Test the location button on an iPhone simulator

The simulator supplies its own coordinates. To try the app with a location in Busan:

1. In the Simulator menu bar, choose **Features → Location → Custom Location**.
2. Enter latitude `35.18` and longitude `129.08`.
3. In the app, search for `Hanoi,VN`, then tap **My location**. The report should switch to the Busan area.
4. Pull down to refresh. The app should continue showing weather for the simulated location.

## Project structure

Paths below are relative to the `weather_app` folder.

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | Starts the Flutter app. |
| `lib/screens/` | Contains the loading, weather, and city search screens. |
| `lib/services/` | Handles device location and OpenWeather requests. |
| `lib/models/` | Converts the API response into a `WeatherData` object. |
| `lib/widgets/` | Contains reusable components including `GlassCard`, `GradientBackground`, `InfoTile`, and `SunTimesCard`. |
| `lib/utilities/` | Contains shared styles, formatters, and weather visuals. |
| `lib/data/` | Contains sample weather data used for development and testing. |
| `test/` | Contains offline tests for weather data parsing and the sample weather screen. |

## Verification

The project passed `flutter analyze`, all three offline tests, and `flutter build web`. Live location lookup and weather loading were also verified on an iPhone 16e simulator.

To repeat the automated checks, run these commands from the `weather_app` folder:

```bash
flutter analyze
flutter test
flutter build web
```

## Author

Jiwan Koirala 
