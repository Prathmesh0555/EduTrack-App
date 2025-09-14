class AppRoutes {
  // Auth Routes
  static const String login = '/login';
  static const String registerStudent = '/register/student';
  static const String registerFaculty = '/register/faculty';

  // Student Routes
  static const String studentHome = '/student/home';
  static const String studentAttendance = '/student/attendance';
  static const String studentAttendanceHistory = '/student/attendance/history';
  static const String studentProfile = '/student/profile';

  // Faculty Routes
  static const String facultyHome = '/faculty/home';
  static const String facultyClassAttendance = '/faculty/attendance/class';
  static const String facultyStudentList = '/faculty/students';
  static const String facultyManageStudents = '/faculty/students/manage';
  static const String facultyProfile = '/faculty/profile';

  // Common Routes
  static const String splash = '/splash';
  static const String error = '/error';
  static const String networkError = '/error/network';
  static const String settings = '/settings';
  static const String onboarding = '/onboarding';

  // Camera Routes
  static const String faceCamera = '/camera/face';

  // Route names for easy reference
  static Map<String, String> routeNames = {
    login: 'Login',
    registerStudent: 'Student Registration',
    registerFaculty: 'Faculty Registration',
    studentHome: 'Student Dashboard',
    studentAttendance: 'Mark Attendance',
    studentAttendanceHistory: 'Attendance History',
    studentProfile: 'Student Profile',
    facultyHome: 'Faculty Dashboard',
    facultyClassAttendance: 'Class Attendance',
    facultyStudentList: 'Student List',
    facultyManageStudents: 'Manage Students',
    facultyProfile: 'Faculty Profile',
    splash: 'Splash',
    error: 'Error',
    networkError: 'Network Error',
    settings: 'Settings',
    onboarding: 'Onboarding',
    faceCamera: 'Face Camera',
  };

  // Get route name from path
  static String getRouteName(String path) {
    return routeNames[path] ?? 'Unknown Route';
  }

  // Check if route requires authentication
  static bool requiresAuth(String route) {
    final publicRoutes = [
      splash,
      login,
      registerStudent,
      registerFaculty,
      onboarding,
      error,
      networkError,
    ];
    return !publicRoutes.contains(route);
  }

  // Get initial route based on auth status
  static String getInitialRoute(bool isAuthenticated, bool hasCompletedOnboarding) {
    if (!hasCompletedOnboarding) {
      return onboarding;
    }
    return isAuthenticated ? studentHome : login;
  }
}