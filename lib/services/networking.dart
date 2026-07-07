import 'dart:convert';

import 'package:http/http.dart' as http;

/// A helper class responsible for making HTTP requests
/// and decoding JSON responses.
class NetworkHelper {
  NetworkHelper(this.url);

  /// The API endpoint to send the request to.
  final String url;

  /// Sends an HTTP GET request and returns the decoded JSON response.
  ///
  /// Returns `null` if the request is unsuccessful.
  Future getData() async {
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      String data = response.body;

      var decodedData = jsonDecode(data);

      return decodedData;
    } else {
      print('Error: ${response.statusCode}');
      print('Response: ${response.body}');
    }
  }
}

