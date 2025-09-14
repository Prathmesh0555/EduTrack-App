import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkUtils {
  static Map<String, String> getHeaders({String? token}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  static dynamic handleResponse(http.Response response) {
    final String res = response.body;
    final int statusCode = response.statusCode;

    if (statusCode < 200 || statusCode >= 300) {
      throw Exception('Error: ${response.reasonPhrase}');
    }

    return json.decode(res);
  }

  static bool isSuccessResponse(Map<String, dynamic> response) {
    return response['success'] == true;
  }

  static String getErrorMessage(Map<String, dynamic> response) {
    return response['message'] ?? 'An unknown error occurred';
  }

  static String getErrorFromException(Exception e) {
    if (e.toString().contains('SocketException') ||
        e.toString().contains('HttpException')) {
      return 'Network error. Please check your connection.';
    } else if (e.toString().contains('FormatException')) {
      return 'Invalid response from server.';
    } else {
      return 'An unexpected error occurred.';
    }
  }
}