import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:clima_flutter/services/weather.dart';
import 'package:clima_flutter/screens/location_screen.dart';

/// Initial screen displayed while retrieving the user's location
/// and loading the first weather data.
class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();

    // Start loading weather data as soon as the screen is initialized.
    getLocationData();
  }

  /// Retrieves weather information using the user's current location.
  ///
  /// Navigates to the LocationScreen when data is successfully fetched.
  /// Displays an error message if the request fails.
  void getLocationData() async {
    var weatherData = await WeatherModel().getLocationWeather();

    // Prevent UI updates if the widget has already been removed.
    if (!mounted) return;

    if (weatherData != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return LocationScreen(locationWeather: weatherData);
          },
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to retrieve weather data.'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Shows a loading animation while fetching weather data.
        child: SpinKitPouringHourGlassRefined(
          color: Colors.white,
          size: 100.0,
        ),
      ),
    );
  }
}
