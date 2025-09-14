import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';


class StorageService {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  late SharedPreferences _preferences;

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // Secure storage methods
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'auth_token');
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: 'auth_token');
  }

  // Preferences storage methods
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _preferences.setString('user_data', json.encode(userData));
  }

  Future<Map<String, dynamic>?> getUserData() async {
    final data = _preferences.getString('user_data');
    if (data != null) {
      return json.decode(data);
    }
    return null;
  }

  Future<void> clearUserData() async {
    await _preferences.remove('user_data');
  }

  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    await _preferences.clear();
  }
}