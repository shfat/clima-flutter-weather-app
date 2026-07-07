import 'dart:async';

import 'package:geolocator/geolocator.dart';

/// Handles retrieving the user's current geographic location.
class Location {
  double latitude = 0.0;
  double longitude = 0.0;

  /// Requests location permission (if needed) and retrieves
  /// the user's current coordinates.
  Future<void> getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          print('Location permission denied by the user.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('Location permission permanently denied.');
        return;
      }

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        print('Location services are disabled.');
        return;
      }

      print('Retrieving current location...');

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 10),
      );

      latitude = position.latitude;
      longitude = position.longitude;

      print('Location retrieved: $latitude, $longitude');
    } on TimeoutException catch (_) {
      print('Location request timed out.');
    } catch (e) {
      print('Failed to retrieve location: $e');
    }
  }
}

