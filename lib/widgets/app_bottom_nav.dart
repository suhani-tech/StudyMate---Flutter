import 'package:flutter/material.dart';
import '../screens/home_dashboard_screen.dart';
import '../screens/notes_screen.dart';
import '../screens/study_planner_screen.dart';
import '../screens/profile_screen.dart';

/// Shared bottom navigation bar (Home, Notes, Calendar, Progress, Profile)
/// used across the main app screens, matching every wireframe's footer nav.
///
/// Tapping an item replaces the current screen so we don't build up a
/// large navigation stack — consistent with typical bottom-tab behavior.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;

  const AppBottomNav({super.key, required this.currentIndex});

  void _onTap(BuildContext context, int index) {
    if (index == currentIndex) return;

    Widget destination;
    switch (index) {
      case 0:
        destination = const HomeDashboardScreen();
        break;
      case 1:
        destination = const NotesScreen();
        break;
      case 2:
        destination = const StudyPlannerScreen();
        break;
      case 3:
        // "Progress" tab reuses the Home dashboard's progress data view.
        destination = const HomeDashboardScreen(initialTab: 3);
        break;
      case 4:
      default:
        destination = const ProfileScreen();
        break;
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (_, __, ___) => destination,
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => _onTap(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.description_rounded),
          label: 'Notes',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month_rounded),
          label: 'Calendar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart_rounded),
          label: 'Progress',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ],
    );
  }
}
