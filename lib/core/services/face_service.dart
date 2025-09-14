import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;
import 'package:edutrack_app/core/services/api_service.dart';

class FaceService {
  final ApiService _apiService = ApiService();

  Future<String?> captureFace() async {
    try {
      // Get available cameras
      final cameras = await availableCameras();
      final firstCamera = cameras.first;

      // Initialize camera controller
      final controller = CameraController(
        firstCamera,
        ResolutionPreset.medium,
      );

      await controller.initialize();

      // Take picture
      final image = await controller.takePicture();

      // Convert to base64
      final bytes = await File(image.path).readAsBytes();
      final base64Image = base64Encode(bytes);

      // Dispose controller
      await controller.dispose();

      return base64Image;
    } catch (e) {
      throw Exception('Failed to capture face: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> markAttendance(
      String imageBase64,
      String subject,
      String className,
      String division,
      ) async {
    try {
      final response = await _apiService.request(
        'face-recognition/recognize',
        data: {
          'image': imageBase64,
          'subject': subject,
          'class': className,
          'division': division,
        },
        method: 'POST',
      );

      return response;
    } catch (e) {
      throw Exception('Failed to mark attendance: ${e.toString()}');
    }
  }

  Future<List<Map<String, dynamic>>> getAttendanceRecords(String studentId) async {
    try {
      final response = await _apiService.request(
        'face-recognition/attendance?studentId=$studentId',
        method: 'GET',
      );

      if (response['success']) {
        return List<Map<String, dynamic>>.from(response['attendance']);
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch attendance records');
      }
    } catch (e) {
      throw Exception('Failed to get attendance records: ${e.toString()}');
    }
  }

  Future<List<Map<String, dynamic>>> getClassAttendance(
      String className,
      String division,
      String date,
      ) async {
    try {
      final response = await _apiService.request(
        'attendance/class?className=$className&division=$division&date=$date',
        method: 'GET',
      );

      if (response['success']) {
        return List<Map<String, dynamic>>.from(response['attendance']);
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch class attendance');
      }
    } catch (e) {
      throw Exception('Failed to get class attendance: ${e.toString()}');
    }
  }
}