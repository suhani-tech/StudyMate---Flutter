import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/daily_quote_card.dart';
import '../widgets/note_card.dart';
import '../widgets/progress_ring.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/task_tile.dart';
import 'notes_screen.dart';
import 'study_planner_screen.dart';
import 'todo_list_screen.dart';
import 'pomodoro_timer_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  final int initialTab;

  const HomeDashboardScreen({super.key, this.initialTab = 0});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  late bool _showProgressView;

  
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _showProgressView = widget.initialTab == 3;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleCompleted(TaskModel task, bool? value) {
    setState(() => task.isCompleted = value ?? false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _showProgressView ? _buildProgressBody() : _buildHomeBody(),
      ),
      bottomNavigationBar:
          AppBottomNav(currentIndex: _showProgressView ? 3 : 0),
    );
  }

  // ---------------- HOME VIEW ----------------

  Widget _buildHomeBody() {
    final query = _searchQuery.trim();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGreetingHeader(),
          const SizedBox(height: 18),
          _buildSearchBar(),
          const SizedBox(height: 22),
          // When there's an active search query, replace the normal
          // dashboard sections with live-filtered results instead.
          if (query.isNotEmpty) _buildSearchResults(query) else ..._buildDashboardSections(),
        ],
      ),
    );
  }

  /// The normal dashboard content (progress rings, quick actions, tasks,
  /// notes, deadlines, streak, activity) — split out so _buildHomeBody
  /// can swap it out for search results without duplicating the search
  /// bar / greeting header above it.
  List<Widget> _buildDashboardSections() {
    return [
          
          const DailyQuoteCard(),
          const SizedBox(height: 24),
          const Text('Today\'s Progress', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          _buildProgressRow(),
          const SizedBox(height: 24),
          const Text('Quick Actions', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          _buildQuickActionsGrid(),
          const SizedBox(height: 24),
          const Text('Today\'s Tasks', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          ...AppData.tasks.map(
            (task) => TaskTile(
              task: task,
              onChanged: (v) => _toggleCompleted(task, v),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Saved Notes', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AppData.notes.length > 4 ? 4 : AppData.notes.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final note = AppData.notes[index];
              return NoteCard(
                note: note,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const NotesScreen()),
                ),
                onFavoriteToggle: () =>
                    setState(() => note.isFavorite = !note.isFavorite),
              );
            },
          ),
          const SizedBox(height: 24),
          const Text('Upcoming Deadlines', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          ...AppData.upcomingEvents.take(2).map(
                (event) => _DeadlineTile(
                  title: event['title']!,
                  date: event['date']!,
                ),
              ),
          const SizedBox(height: 24),
          _buildStudyStreakBanner(),
          const SizedBox(height: 24),
          const Text('Recent Activity', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          const _ActivityTile(
            icon: Icons.check_circle_rounded,
            iconColor: AppColors.lowPriority,
            text: 'Completed DBMS Assignment',
          ),
          const _ActivityTile(
            icon: Icons.note_add_rounded,
            iconColor: AppColors.primary,
            text: 'Added Mobile App Assignment',
          ),
          const _ActivityTile(
            icon: Icons.image_rounded,
            iconColor: AppColors.mediumPriority,
            text: 'Uploaded Class Notes',
          ),
          const SizedBox(height: 12),
    ];
  }

  Widget _buildSearchResults(String query) {
    final lowerQuery = query.toLowerCase();

    final matchingTasks = AppData.tasks.where((t) {
      return t.title.toLowerCase().contains(lowerQuery) ||
          t.subject.toLowerCase().contains(lowerQuery);
    }).toList();

    final matchingNotes = AppData.notes.where((n) {
      return n.title.toLowerCase().contains(lowerQuery) ||
          n.subject.toLowerCase().contains(lowerQuery);
    }).toList();

    final hasResults = matchingTasks.isNotEmpty || matchingNotes.isNotEmpty;

    if (!hasResults) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Column(
            children: [
              const Icon(Icons.search_off_rounded, size: 40, color: AppColors.textHint),
              const SizedBox(height: 12),
              Text(
                'No results for "$query"',
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Results for "$query"', style: _sectionTitleStyle),
        const SizedBox(height: 12),
        if (matchingTasks.isNotEmpty) ...[
          Text('Tasks (${matchingTasks.length})',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          ...matchingTasks.map(
            (task) => TaskTile(task: task, onChanged: (v) => _toggleCompleted(task, v)),
          ),
          const SizedBox(height: 16),
        ],
        if (matchingNotes.isNotEmpty) ...[
          Text('Notes (${matchingNotes.length})',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: matchingNotes.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final note = matchingNotes[index];
              return NoteCard(
                note: note,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const NotesScreen()),
                ),
                onFavoriteToggle: () => setState(() => note.isFavorite = !note.isFavorite),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildGreetingHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning, ${AppData.studentName}! 👋',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Today, August 02, 2026',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        Stack(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.pastelLavender,
              child: Icon(Icons.person_rounded, color: AppColors.primary),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: AppColors.lowPriority,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.soft,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          border: InputBorder.none,
          icon: const Icon(Icons.search_rounded, color: AppColors.textHint),
          hintText: 'Search notes, tasks, subjects...',
          hintStyle: const TextStyle(fontSize: 13),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textHint),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildProgressRow() {
    return Container(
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
            label: 'Study\nProgress',
          ),
          ProgressRing(
            percent: 0.8,
            color: AppColors.ringBlue,
            centerText: '8/10',
            label: 'Tasks\nCompleted',
          ),
          ProgressRing(
            percent: 0.92,
            color: AppColors.ringGreen,
            centerText: '92%',
            label: 'Attendance',
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid() {
    final actions = [
      (
        Icons.add_rounded,
        'Add Task',
        AppColors.pastelLavender,
        () => _openTodo()
      ),
      (
        Icons.edit_note_rounded,
        'New Note',
        AppColors.pastelBlue,
        () => _openNotes()
      ),
      (
        Icons.calendar_month_rounded,
        'Calendar',
        AppColors.pastelPink,
        () => _openPlanner()
      ),
      (
        Icons.menu_book_rounded,
        'Subjects',
        AppColors.pastelMint,
        () => _openPlanner()
      ),
      (
        Icons.timer_rounded,
        'Pomodoro',
        AppColors.pastelCream,
        () => _openPomodoro()
      ),
      (Icons.alarm_rounded, 'Reminder', AppColors.pastelPeach, () {}),
      (
        Icons.notifications_active_rounded,
        'Alerts',
        AppColors.pastelLavender,
        () {}
      ),
      (
        Icons.folder_copy_rounded,
        'Saved Notes',
        AppColors.pastelBlue,
        () => _openNotes()
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return QuickActionCard(
          icon: action.$1,
          label: action.$2,
          color: action.$3,
          onTap: action.$4,
        );
      },
    );
  }

  Widget _buildStudyStreakBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_fire_department_rounded,
              color: Colors.white, size: 30),
          const SizedBox(width: 14),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '7-Day Study Streak',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              Text(
                'Keep going!',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openTodo() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const TodoListScreen()));
  void _openNotes() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const NotesScreen()));
  void _openPlanner() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const StudyPlannerScreen()));
  void _openPomodoro() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const PomodoroTimerScreen()));

  // ---------------- PROGRESS VIEW ----------------

  Widget _buildProgressBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Study Progress',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text('Today, August 02, 2026',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Container(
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
                    percent: 0.82,
                    color: AppColors.ringPurple,
                    centerText: '82%',
                    label: 'Study\nProgress'),
                ProgressRing(
                    percent: 0.75,
                    color: AppColors.ringBlue,
                    centerText: '75%',
                    label: 'Assignment\nCompletion'),
                ProgressRing(
                    percent: 0.94,
                    color: AppColors.ringGreen,
                    centerText: '94%',
                    label: 'Attendance'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Subject Performance', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          ...AppData.subjectPerformance.entries.map(
            (e) => _PerformanceBar(subject: e.key, percent: e.value),
          ),
          const SizedBox(height: 24),
          const Text('Weekly Study Hours', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          _buildWeeklyHoursChart(),
          const SizedBox(height: 24),
          const Text('Achievements', style: _sectionTitleStyle),
          const SizedBox(height: 12),
          _buildAchievements(),
          const SizedBox(height: 24),
          // Week 4: Productivity Score card now sources its quote line
          // from the live ZenQuotes API (with an offline fallback)
          // instead of a hardcoded string.
          const DailyQuoteCard(compact: true),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildWeeklyHoursChart() {
    final hours = AppData.weeklyStudyHours;
    final maxHours = hours.values.reduce((a, b) => a > b ? a : b).toDouble();

    return Container(
      height: 190,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: hours.entries.map((entry) {
          // Capped at 80px tall (instead of 90) so the tallest bar always
          // leaves room for its value label above and day label below,
          // even with font-size variations across devices.
          final barHeight = (entry.value / maxHours) * 80;
          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('${entry.value}',
                  style: const TextStyle(
                      fontSize: 10, color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Container(
                width: 18,
                height: barHeight,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 6),
              Text(entry.key,
                  style: const TextStyle(
                      fontSize: 10, color: AppColors.textSecondary)),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAchievements() {
    final badges = [
      (Icons.local_fire_department_rounded, 'Streak', AppColors.pastelPeach),
      (Icons.star_rounded, 'Top Scores', AppColors.pastelCream),
      (Icons.flag_rounded, 'Weekly Goal', AppColors.pastelMint),
      (Icons.verified_rounded, 'Consistency', AppColors.pastelBlue),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: badges
          .map(
            (b) => Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration:
                      BoxDecoration(color: b.$3, shape: BoxShape.circle),
                  child: Icon(b.$1, color: AppColors.primaryDark, size: 22),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: 60,
                  child: Text(
                    b.$2,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 9, color: AppColors.textSecondary),
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

const TextStyle _sectionTitleStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);

class _DeadlineTile extends StatelessWidget {
  final String title;
  final String date;

  const _DeadlineTile({required this.title, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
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
              color: AppColors.pastelPink,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.event_rounded,
                size: 16, color: AppColors.primaryDark),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600)),
                Text(date,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String text;

  const _ActivityTile(
      {required this.icon, required this.iconColor, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textPrimary)),
          ),
        ],
      ),
    );
  }
}

class _PerformanceBar extends StatelessWidget {
  final String subject;
  final double percent;

  const _PerformanceBar({required this.subject, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(subject,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500)),
              Text('${(percent * 100).toInt()}%',
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 8,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation(AppColors.primaryLight),
            ),
          ),
        ],
      ),
    );
  }
}
