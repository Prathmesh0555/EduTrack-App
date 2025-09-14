import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:edutrack_app/core/services/storage_service.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  static String baseUrl = dotenv.get('API_BASE_URL', fallback: 'http://localhost:5000/api');
  static String? authToken;

  final StorageService _storageService = StorageService();

  Future<void> initialize() async {
    authToken = await _storageService.getToken();
  }

  Future<Map<String, dynamic>> request(
      String endpoint, {
        dynamic data,
        String method = 'GET',
        bool requiresAuth = true,
      }) async {
    try {
      final Uri url = Uri.parse('$baseUrl/$endpoint');
      final Map<String, String> headers = {
        'Content-Type': 'application/json',
      };

      if (requiresAuth && authToken != null) {
        headers['Authorization'] = 'Bearer $authToken';
      }

      http.Response response;

      switch (method) {
        case 'POST':
          response = await http.post(
            url,
            headers: headers,
            body: json.encode(data),
          );
          break;
        case 'PUT':
          response = await http.put(
            url,
            headers: headers,
            body: json.encode(data),
          );
          break;
        case 'DELETE':
          response = await http.delete(
            url,
            headers: headers,
          );
          break;
        default:
          response = await http.get(
            url,
            headers: headers,
          );
      }

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return responseData;
      } else {
        throw Exception(responseData['message'] ?? 'An error occurred');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> setToken(String token) async {
    authToken = token;
    await _storageService.saveToken(token);
  }

  Future<void> clearToken() async {
    authToken = null;
    await _storageService.deleteToken();
  }
}