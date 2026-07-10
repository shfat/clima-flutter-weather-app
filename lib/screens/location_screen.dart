import 'package:clima_flutter/screens/city_screen.dart';
import 'package:flutter/material.dart';
import 'package:clima_flutter/utilities/constants.dart';
import 'package:clima_flutter/services/weather.dart';

/// Displays current weather information and allows users
/// to update weather data by location or city name.
class LocationScreen extends StatefulWidget {
  LocationScreen({this.locationWeather});

  /// Initial weather data retrieved from the user's location.
  final locationWeather;

  @override
  _LocationScreenState createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  WeatherModel weather = WeatherModel();

  late double temperature;
  late String weatherIcon;
  late String cityName;
  late String weatherMessage;

  @override
  void initState() {
    super.initState();

    // Initialize the screen with the provided weather data.
    updateUI(widget.locationWeather);
  }

  /// Updates UI elements based on the received weather data.
  ///
  /// Resets the display values if the weather request fails.
  void updateUI(dynamic weatherData) {
    setState(() {
      if (weatherData == null) {
        temperature = 0;
        weatherIcon = '❌';
        weatherMessage = 'Unable to get weather data';
        cityName = '';
        return;
      }

      double temp = (weatherData['main']['temp'] as num).toDouble();
      temperature = double.parse(temp.toStringAsFixed(1));

      var condition = weatherData['weather'][0]['id'];
      weatherIcon = weather.getWeatherIcon(condition);

      weatherMessage = weather.getMessage(temperature.toInt());
      cityName = weatherData['name'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/location_background.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.8),
              BlendMode.dstATop,
            ),
          ),
        ),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      TextButton(
                        onPressed: () async {
                          // Show loading indicator while fetching location weather.
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                            const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );

                          var weatherData =
                          await weather.getLocationWeather();

                          if (!mounted) return;

                          updateUI(weatherData);

                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.near_me,
                          size: 50.0,
                        ),
                      ),

                      TextButton(
                        onPressed: () async {
                          // Show loading indicator while searching for city weather.
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                            const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );

                          // Navigate to city selection screen and receive the selected city.
                          var typeName = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return CityScreen();
                              },
                            ),
                          );

                          if (typeName != null && typeName.isNotEmpty) {
                            var weatherData =
                            await weather.getCityWeather(typeName);

                            Navigator.pop(context);

                            if (weatherData != null) {
                              updateUI(weatherData);
                            } else {
                              // Display an error message when the city cannot be found.
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'City "$typeName" not found! Please enter the city name correctly.',
                                  ),
                                  backgroundColor: Colors.red,
                                  duration: const Duration(seconds: 4),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );

                              updateUI(null);
                            }
                          } else {
                            // Close loading indicator if no city was selected.
                            Navigator.pop(context);
                          }
                        },
                        child: const Icon(
                          Icons.location_city,
                          size: 50.0,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 80),

                  Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Row(
                      children: <Widget>[
                        Text('$temperature°', style: kTempTextStyle),
                        Text(weatherIcon, style: kConditionTextStyle),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80),

                  Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Text(
                      cityName.isEmpty
                          ? weatherMessage
                          : '$weatherMessage in $cityName',
                      textAlign: TextAlign.left,
                      style: kMessageTextStyle,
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
