import 'package:clima_flutter/services/networking.dart';
import 'package:clima_flutter/services/location.dart';

/// Replace this placeholder with your own OpenWeatherMap API key.
const APIKey = 'YOUR_API_KEY';

/// Base endpoint for the OpenWeatherMap Current Weather API.
const openWeatherMapURL = 'https://api.openweathermap.org/data/2.5/weather';

/// Handles weather data retrieval and provides helper methods
/// for converting weather conditions into user-friendly content.
class WeatherModel {

  /// Fetches weather data for the specified city.
  ///
  /// Returns the decoded API response on success,
  /// or `null` if the request fails.
  Future<dynamic> getCityWeather(String cityName) async {
    try {
      var url = '$openWeatherMapURL?q=$cityName&appid=$APIKey&units=metric';

      NetworkHelper networkHelper = NetworkHelper(url);

      var weatherData = await networkHelper.getData();

      if (weatherData == null) {
        return null;
      }

      return weatherData;
    } catch (e) {
      return null;
    }
  }

  /// Fetches weather data based on the user's current location.
  ///
  /// Returns `null` if the location cannot be determined
  /// or the request fails.
  Future<dynamic> getLocationWeather() async {
    Location location = Location();

    await location.getCurrentLocation();

    if (location.latitude == 0.0 && location.longitude == 0.0) {
      return null;
    }

    NetworkHelper networkHelper = NetworkHelper(
      '$openWeatherMapURL?lat=${location.latitude}&lon=${location.longitude}&APPID=$APIKey&units=metric',
    );

    return await networkHelper.getData();
  }

  /// Converts OpenWeatherMap weather condition codes
  /// into corresponding emoji icons.
  String getWeatherIcon(int condition) {
    if (condition < 300) {
      return '🌩';
    } else if (condition < 400) {
      return '🌧';
    } else if (condition < 600) {
      return '☔️';
    } else if (condition < 700) {
      return '☃️';
    } else if (condition < 800) {
      return '🌫';
    } else if (condition == 800) {
      return '☀️';
    } else if (condition <= 804) {
      return '☁️';
    } else {
      return '🤷‍';
    }
  }

  /// Returns a short weather recommendation
  /// based on the current temperature.
  String getMessage(int temp) {
    if (temp > 25) {
      return 'It\'s 🍦 time';
    } else if (temp > 20) {
      return 'Time for shorts and 👕';
    } else if (temp < 10) {
      return 'You\'ll need 🧣 and 🧤';
    } else {
      return 'Bring a 🧥 just in case';
    }
  }
}
