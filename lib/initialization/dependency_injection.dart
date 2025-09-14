import 'package:edutrack_app/core/services/api_service.dart';
import 'package:edutrack_app/core/services/auth_service.dart';
import 'package:edutrack_app/core/services/face_service.dart';
import 'package:edutrack_app/core/services/storage_service.dart';

Future<void> initDependencies() async {
  // Initialize storage service first
  final storageService = StorageService();
  await storageService.init();

  // Initialize API service with stored token
  final apiService = ApiService();
  await apiService.initialize();

  // Other services will be initialized as needed through their constructors
}