import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../models/note_model.dart';
import '../theme/app_colors.dart';

/// Static mock data used to populate the UI prototype.
/// Per project requirements there is NO backend / API / database —
/// all data below is hard-coded sample content purely for demonstration.
class AppData {
  AppData._();

  static String studentName = 'Suhani';
  static String studentFullName = 'Suhani Singh';
  static String studentInfo = 'Stanford University • Computer Science';

  static List<TaskModel> tasks = [
    TaskModel(
      id: 't1',
      title: 'DBMS Assignment',
      subject: 'Database Management',
      dueLabel: 'Due Today',
      priority: TaskPriority.high,
    ),
    TaskModel(
      id: 't2',
      title: 'Mobile App Design',
      subject: 'App Development',
      dueLabel: '4:00 PM',
      priority: TaskPriority.medium,
    ),
    TaskModel(
      id: 't3',
      title: 'Operating Systems Revision',
      subject: 'Chapter 5 - Deadlocks',
      dueLabel: 'Tomorrow',
      priority: TaskPriority.low,
    ),
    TaskModel(
      id: 't4',
      title: 'Data Structures Practice',
      subject: 'Trees & Graphs',
      dueLabel: 'This Week',
      priority: TaskPriority.medium,
    ),
  ];

  static List<NoteFolder> folders = const [
    NoteFolder(name: 'DBMS', color: AppColors.pastelPink, icon: Icons.storage_rounded),
    NoteFolder(name: 'Mobile App Dev', color: AppColors.pastelPeach, icon: Icons.phone_iphone_rounded),
    NoteFolder(name: 'Operating Systems', color: AppColors.pastelBlue, icon: Icons.memory_rounded),
    NoteFolder(name: 'Data Structures', color: AppColors.pastelMint, icon: Icons.account_tree_rounded),
    NoteFolder(name: 'Personal Notes', color: AppColors.pastelLavender, icon: Icons.person_rounded),
  ];

  static List<NoteModel> notes = [
    NoteModel(
      id: 'n1',
      title: 'DBMS Unit 3 Notes',
      subject: 'Normalization & Keys',
      lastEdited: 'Last edited Jun 1, 8:12 PM',
      color: AppColors.pastelPink,
      isFavorite: true,
    ),
    NoteModel(
      id: 'n2',
      title: 'UI Design Ideas',
      subject: 'Mobile App Development',
      lastEdited: 'Last edited Jun 1, 1:22 PM',
      color: AppColors.pastelBlue,
    ),
    NoteModel(
      id: 'n3',
      title: 'Operating Systems',
      subject: 'Deadlock Handling',
      lastEdited: 'Last edited Jun 1, 12:20 PM',
      color: AppColors.pastelMint,
    ),
    NoteModel(
      id: 'n4',
      title: 'Exam Preparation Checklist',
      subject: 'Semester Revision',
      lastEdited: 'Last edited Jun 1, 11:14 AM',
      color: AppColors.pastelCream,
      isFavorite: true,
    ),
  ];

  static List<Map<String, String>> upcomingEvents = [
    {'title': 'DBMS Exam', 'date': '12 Aug - 10:00 AM'},
    {'title': 'Mobile App Assignment', 'date': '15 Aug - 3:30 PM'},
    {'title': 'Semester Revision', 'date': '17 Aug - 7:00 PM'},
    {'title': 'Aptitude Practice', 'date': '20 Aug - 6:00 PM'},
  ];

  static Map<String, double> subjectPerformance = {
    'DBMS': 0.85,
    'Operating Systems': 0.70,
    'Mobile App Development': 0.92,
  };

  static Map<String, int> weeklyStudyHours = {
    'Mon': 3,
    'Tue': 4,
    'Wed': 2,
    'Thu': 5,
    'Fri': 4,
    'Sat': 6,
    'Sun': 2,
  };
}
