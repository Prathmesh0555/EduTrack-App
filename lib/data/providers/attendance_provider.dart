import 'package:flutter/foundation.dart';
import 'package:edutrack_app/core/services/face_service.dart';
import 'package:edutrack_app/data/models/attendance_model.dart';

class AttendanceProvider with ChangeNotifier {
  final FaceService _faceService = FaceService();

  List<AttendanceRecord> _attendanceRecords = [];
  List<AttendanceRecord> _classAttendance = [];
  bool _isLoading = false;
  String? _error;

  List<AttendanceRecord> get attendanceRecords => _attendanceRecords;
  List<AttendanceRecord> get classAttendance => _classAttendance;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> markAttendance(
      String imageBase64,
      String subject,
      String className,
      String division,
      ) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _faceService.markAttendance(
        imageBase64,
        subject,
        className,
        division,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> fetchStudentAttendance(String studentId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final records = await _faceService.getAttendanceRecords(studentId);
      _attendanceRecords = records.map((data) => AttendanceRecord.fromJson(data)).toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> fetchClassAttendance(
      String className,
      String division,
      String date,
      ) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final records = await _faceService.getClassAttendance(className, division, date);
      _classAttendance = records.map((data) => AttendanceRecord.fromJson(data)).toList();

      _isLoading = false;
      notifyListeners();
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