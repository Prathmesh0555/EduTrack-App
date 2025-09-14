import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/core/constants/theme.dart';
import 'package:edutrack_app/data/providers/auth_provider.dart';
import 'package:edutrack_app/data/providers/user_provider.dart';
import 'package:edutrack_app/presentation/screens/auth/login_screen.dart';
import 'package:edutrack_app/presentation/screens/student/student_home.dart';
import 'package:edutrack_app/presentation/screens/faculty/faculty_home.dart';
import 'package:edutrack_app/presentation/screens/common/splash_screen.dart';

class FaceAttendanceApp extends StatelessWidget {
  const FaceAttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'Face Attendance',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: const AppWrapper(),
      ),
    );
  }
}

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        if (auth.isLoading) {
          return const SplashScreen();
        }

        if (auth.user == null) {
          return const LoginScreen();
        }

        // Route based on user type
        if (auth.user!.role == 'student') {
          return const StudentHome();
        } else if (auth.user!.role == 'faculty') {
          return const FacultyHome();
        }

        return const LoginScreen();
      },
    );
  }
}