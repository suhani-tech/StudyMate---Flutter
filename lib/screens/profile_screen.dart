import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/progress_ring.dart';
import 'settings_screen.dart';
import 'login_screen.dart';
import 'study_planner_screen.dart';
import 'notes_screen.dart';
import 'home_dashboard_screen.dart';

void _showComingSoon(BuildContext context, String feature) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
        content: Text('$feature is not wired up in this UI prototype.'),
        duration: const Duration(seconds: 2)),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.fromBorderSide(
                          BorderSide(color: AppColors.primaryLight, width: 2)),
                    ),
                    child: const CircleAvatar(
                      radius: 42,
                      backgroundColor: AppColors.pastelLavender,
                      child: Icon(Icons.person_rounded,
                          size: 46, color: AppColors.primary),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.edit_rounded,
                          size: 14, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(AppData.studentFullName,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(AppData.studentInfo,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.pastelLavender,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('Student',
                    style:
                        TextStyle(fontSize: 10, color: AppColors.primaryDark)),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.pastelCream,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.local_fire_department_rounded,
                        color: AppColors.mediumPriority),
                    SizedBox(width: 10),
                    Text('7-Day Study Streak',
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600)),
                    Spacer(),
                    Text('Keep going!',
                        style: TextStyle(
                            fontSize: 11, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppShadows.soft,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ProgressRing(
                        percent: 0.75,
                        color: AppColors.ringPurple,
                        centerText: '75%',
                        label: 'Study\nProgress'),
                    ProgressRing(
                        percent: 0.8,
                        color: AppColors.ringBlue,
                        centerText: '8/10',
                        label: 'Tasks\nCompleted'),
                    ProgressRing(
                        percent: 0.92,
                        color: AppColors.ringGreen,
                        centerText: '92%',
                        label: 'Attendance'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: const Text('Weekly Focus',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              ...AppData.subjectPerformance.entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(e.key,
                              style: const TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w500)),
                          Text('${(e.value * 100).toInt()}%',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: e.value,
                          minHeight: 8,
                          backgroundColor: AppColors.border,
                          valueColor: const AlwaysStoppedAnimation(
                              AppColors.primaryLight),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _ProfileMenuItem(
                icon: Icons.school_rounded,
                color: AppColors.pastelLavender,
                label: 'My Academic Plan',
                onTap: () => _showComingSoon(context, 'My Academic Plan'),
              ),
              _ProfileMenuItem(
                icon: Icons.bar_chart_rounded,
                color: AppColors.pastelBlue,
                label: 'Semester Results',
                onTap: () => _showComingSoon(context, 'Semester Results'),
              ),
              _ProfileMenuItem(
                icon: Icons.event_note_rounded,
                color: AppColors.pastelPink,
                label: 'Upcoming Deadlines',
                trailingText: '${AppData.upcomingEvents.length}',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const StudyPlannerScreen()),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.emoji_events_rounded,
                color: AppColors.pastelCream,
                label: 'Achievements & Badges',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => const HomeDashboardScreen(initialTab: 3)),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.folder_rounded,
                color: AppColors.pastelMint,
                label: 'Saved Notes & Documents',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const NotesScreen()),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.alarm_rounded,
                color: AppColors.pastelPeach,
                label: 'Study Reminders & Alarms',
                onTap: () =>
                    _showComingSoon(context, 'Study Reminders & Alarms'),
              ),
              _ProfileMenuItem(
                icon: Icons.groups_rounded,
                color: AppColors.pastelLavender,
                label: 'University Community',
                onTap: () => _showComingSoon(context, 'University Community'),
              ),
              _ProfileMenuItem(
                icon: Icons.settings_rounded,
                color: AppColors.pastelBlue,
                label: 'Settings & Preferences',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                ),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                ),
                icon: const Icon(Icons.logout_rounded,
                    color: AppColors.highPriority),
                label: const Text('Log Out',
                    style: TextStyle(color: AppColors.highPriority)),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 4),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String? trailingText;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppShadows.soft,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 18, color: AppColors.primaryDark),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500)),
            ),
            if (trailingText != null)
              Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.highPriority.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(trailingText!,
                    style: const TextStyle(
                        fontSize: 10, color: AppColors.highPriority)),
              ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}
