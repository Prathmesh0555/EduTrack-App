import 'package:edutrack_app/core/services/api_service.dart';
import 'package:edutrack_app/data/models/user_model.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  Future<User> login(String email, String password) async {
    try {
      final response = await _apiService.request(
        'auth/login',
        data: {'email': email, 'password': password},
        method: 'POST',
        requiresAuth: false,
      );

      if (response['success']) {
        final token = response['token'];
        await _apiService.setToken(token);

        final userData = response['user'];
        return User.fromJson(userData);
      } else {
        throw Exception(response['message'] ?? 'Login failed');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<User> registerStudent({
    required String name,
    required String email,
    required String password,
    required String rollNo,
    required String faceImage,
  }) async {
    try {
      final response = await _apiService.request(
        'auth/register/student',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'rollNo': rollNo,
          'faceImage': faceImage,
        },
        method: 'POST',
        requiresAuth: false,
      );

      if (response['success']) {
        final token = response['token'];
        await _apiService.setToken(token);

        final userData = response['user'];
        return User.fromJson(userData);
      } else {
        throw Exception(response['message'] ?? 'Registration failed');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<User> registerFaculty({
    required String name,
    required String email,
    required String password,
    required String employeeId,
    required String faceImage,
  }) async {
    try {
      final response = await _apiService.request(
        'auth/register/faculty',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'employeeId': employeeId,
          'faceImage': faceImage,
        },
        method: 'POST',
        requiresAuth: false,
      );

      if (response['success']) {
        final token = response['token'];
        await _apiService.setToken(token);

        final userData = response['user'];
        return User.fromJson(userData);
      } else {
        throw Exception(response['message'] ?? 'Registration failed');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    await _apiService.clearToken();
  }
}