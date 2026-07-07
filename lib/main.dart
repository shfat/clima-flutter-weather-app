import 'package:flutter/material.dart';
import 'package:clima_flutter/screens/loading_screen.dart';

void main() => runApp(MyApp());

/// The root widget of the application.
///
/// Configures the global theme and sets the initial screen.
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Apply the default dark theme across the application.
      theme: ThemeData.dark(),

      // Display the loading screen while retrieving weather data.
      home: LoadingScreen(),

      debugShowCheckedModeBanner: false,
    );
  }
}
