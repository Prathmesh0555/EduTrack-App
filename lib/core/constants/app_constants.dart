class AppConstants {
  // API Endpoints
  static const String baseUrl = 'http://localhost:5000/api';
  static const String loginEndpoint = 'auth/login';
  static const String registerStudentEndpoint = 'auth/register/student';
  static const String registerFacultyEndpoint = 'auth/register/faculty';
  static const String faceRecognitionEndpoint = 'face-recognition/recognize';
  static const String studentProfileEndpoint = 'students/profile';
  static const String studentAttendanceEndpoint = 'face-recognition/attendance';
  static const String allStudentsEndpoint = 'students';
  static const String classAttendanceEndpoint = 'attendance/class';

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';

  // App Strings
  static const String appName = 'Face Attendance';
  static const String appVersion = '1.0.0';

  // Error Messages
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String unauthorizedError = 'Unauthorized. Please login again.';
  static const String unknownError = 'An unknown error occurred.';

  // Validation Messages
  static const String emailRequired = 'Email is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength = 'Password must be at least 6 characters';
  static const String nameRequired = 'Name is required';
  static const String rollNoRequired = 'Roll number is required';
  static const String employeeIdRequired = 'Employee ID is required';

  // Success Messages
  static const String loginSuccess = 'Login successful';
  static const String registrationSuccess = 'Registration successful';
  static const String attendanceMarked = 'Attendance marked successfully';

  // Default Values
  static const String defaultClassName = '10th';
  static const String defaultDivision = 'A';

  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'hh:mm a';
  static const String dateTimeFormat = 'dd/MM/yyyy hh:mm a';

  // Camera Settings
  static const double cameraAspectRatio = 3/4;
  static const int cameraResolutionPreset = 720; // 720p
}