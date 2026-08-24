import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

/// StudyMate — Smart Study Planner
/// Flutter UI Prototype (Frontend Only — no backend, API, or database)
///
/// Entry point of the app. Sets up the MaterialApp with the shared
/// pastel Material 3 theme and starts on the Splash Screen, which then
/// flows: Splash -> Onboarding -> Login/Sign Up -> Home Dashboard and
/// the rest of the app via bottom navigation.
void main() {
  runApp(const StudyMateApp());
}

class StudyMateApp extends StatelessWidget {
  const StudyMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
