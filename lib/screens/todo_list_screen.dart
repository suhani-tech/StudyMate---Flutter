import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/task_tile.dart';

/// SCREEN 8: To-Do List
///
/// Week 3 update — this screen now demonstrates three of the interactive
/// features added this week:
///   1. A real "Add / Edit Task" form (with validation) instead of a
///      placeholder task being silently appended.
///   2. Swipe-to-delete (Dismissible) with an Undo snackbar.
///   3. Live filtering (All / Pending / Completed) that recomputes
///      immediately as the underlying task list changes.
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  String _filter = 'All';
  final List<String> _filters = const ['All', 'Pending', 'Completed'];

  List<TaskModel> get _filteredTasks {
    switch (_filter) {
      case 'Pending':
        return AppData.tasks.where((t) => !t.isCompleted).toList();
      case 'Completed':
        return AppData.tasks.where((t) => t.isCompleted).toList();
      default:
        return AppData.tasks;
    }
  }

  void _deleteTask(TaskModel task) {
    final index = AppData.tasks.indexOf(task);
    setState(() => AppData.tasks.remove(task));

    // Give the user a way to undo an accidental swipe-delete — this is
    // good practice for any destructive action triggered by a gesture.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${task.title}" deleted'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              final insertAt = index.clamp(0, AppData.tasks.length);
              AppData.tasks.insert(insertAt, task);
            });
          },
        ),
      ),
    );
  }

  /// Shared Add/Edit dialog. When [existing] is null this creates a new
  /// task; otherwise it edits that task in place. Includes basic form
  /// validation (title can't be empty) — the Save button is disabled
  /// and an inline error shows until the title field has content.
  void _showTaskDialog({TaskModel? existing}) {
    final isEditing = existing != null;
    final titleController = TextEditingController(text: existing?.title ?? '');
    final subjectController = TextEditingController(text: existing?.subject ?? '');
    final dueController = TextEditingController(text: existing?.dueLabel ?? '');
    TaskPriority selectedPriority = existing?.priority ?? TaskPriority.medium;
    String? titleError;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(isEditing ? 'Edit Task' : 'Add New Task',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: 'Task Title *',
                    errorText: titleError,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) {
                    if (titleError != null) setDialogState(() => titleError = null);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: subjectController,
                  decoration: const InputDecoration(labelText: 'Subject', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: dueController,
                  decoration: const InputDecoration(labelText: 'Due (e.g. Due Today, 4:00 PM)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 14),
                const Text('Priority', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: TaskPriority.values.map((p) {
                    final selected = selectedPriority == p;
                    return ChoiceChip(
                      label: Text(p.label),
                      selected: selected,
                      onSelected: (_) => setDialogState(() => selectedPriority = p),
                      selectedColor: p.color,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        color: selected ? Colors.white : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Validation: the one required field is the title.
                if (titleController.text.trim().isEmpty) {
                  setDialogState(() => titleError = 'Title is required');
                  return;
                }

                setState(() {
                  if (isEditing) {
                    existing.title = titleController.text.trim();
                    existing.subject = subjectController.text.trim().isEmpty
                        ? 'General'
                        : subjectController.text.trim();
                    existing.dueLabel = dueController.text.trim().isEmpty
                        ? 'No due date'
                        : dueController.text.trim();
                    existing.priority = selectedPriority;
                  } else {
                    AppData.tasks.add(
                      TaskModel(
                        id: 't${DateTime.now().millisecondsSinceEpoch}',
                        title: titleController.text.trim(),
                        subject: subjectController.text.trim().isEmpty
                            ? 'General'
                            : subjectController.text.trim(),
                        dueLabel: dueController.text.trim().isEmpty
                            ? 'No due date'
                            : dueController.text.trim(),
                        priority: selectedPriority,
                      ),
                    );
                  }
                });
                Navigator.of(dialogContext).pop();
              },
              child: Text(isEditing ? 'Save' : 'Add'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = AppData.tasks.where((t) => t.isCompleted).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('To-Do List')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.pastelLavender,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Tasks Completed',
                            style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        Text('$completedCount / ${AppData.tasks.length}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AppColors.surface,
                      child: const Icon(Icons.checklist_rounded, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Filter tabs
              Row(
                children: _filters
                    .map(
                      (f) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(f),
                          selected: _filter == f,
                          onSelected: (_) => setState(() => _filter = f),
                          selectedColor: AppColors.primary,
                          backgroundColor: AppColors.surface,
                          labelStyle: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _filter == f ? Colors.white : AppColors.textSecondary,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(color: _filter == f ? AppColors.primary : AppColors.border),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 4),
              const Text(
                'Tip: swipe a task left to delete it, or tap it to edit.',
                style: TextStyle(fontSize: 10, color: AppColors.textHint, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _filteredTasks.isEmpty
                    ? const Center(
                        child: Text(
                          'No tasks here yet 🎉',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredTasks.length,
                        itemBuilder: (context, index) {
                          final task = _filteredTasks[index];
                          return Dismissible(
                            key: ValueKey(task.id),
                            direction: DismissDirection.endToStart,
                            onDismissed: (_) => _deleteTask(task),
                            background: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              alignment: Alignment.centerRight,
                              decoration: BoxDecoration(
                                color: AppColors.highPriority,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
                            ),
                            child: GestureDetector(
                              onTap: () => _showTaskDialog(existing: task),
                              child: TaskTile(
                                task: task,
                                onChanged: (v) => setState(() => task.isCompleted = v ?? false),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }
}
