import 'package:flutter/foundation.dart';
import 'package:edutrack_app/core/services/api_service.dart';
import 'package:edutrack_app/data/models/user_model.dart';

class UserProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<User> _students = [];
  List<User> _faculty = [];
  bool _isLoading = false;
  String? _error;

  List<User> get students => _students;
  List<User> get faculty => _faculty;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchAllStudents() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _apiService.request('students/', method: 'GET');

      if (response['success']) {
        _students = (response['students'] as List)
            .map((data) => User.fromJson(data))
            .toList();
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch students');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> fetchAllFaculty() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _apiService.request('faculty/', method: 'GET');

      if (response['success']) {
        _faculty = (response['faculty'] as List)
            .map((data) => User.fromJson(data))
            .toList();
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch faculty');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<User> getStudentProfile() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _apiService.request('students/profile', method: 'GET');

      if (response['success']) {
        _isLoading = false;
        notifyListeners();
        return User.fromJson(response['student']);
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch student profile');
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}