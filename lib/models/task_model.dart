import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Priority level for a task, matching the "High / Medium / Low" tags
/// seen on the Home Dashboard and To-Do List wireframes.
enum TaskPriority { high, medium, low }

extension TaskPriorityX on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.high:
        return 'High';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.low:
        return 'Low';
    }
  }

  Color get color {
    switch (this) {
      case TaskPriority.high:
        return AppColors.highPriority;
      case TaskPriority.medium:
        return AppColors.mediumPriority;
      case TaskPriority.low:
        return AppColors.lowPriority;
    }
  }
}

/// Simple in-memory Task model.
/// No backend / database — this only lives in app state (see utils/app_data.dart).
///
/// Note: title/subject/dueLabel/priority are mutable (not final) so the
/// To-Do List's "Edit Task" feature can update an existing task in place
/// instead of having to remove and re-insert it.
class TaskModel {
  final String id;
  String title;
  String subject;
  String dueLabel; // e.g. "Due Today", "4:00 PM"
  TaskPriority priority;
  bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.dueLabel,
    required this.priority,
    this.isCompleted = false,
  });
}
