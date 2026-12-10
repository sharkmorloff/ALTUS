import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskStore extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get active => _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get overdue =>
      _tasks.where((t) => t.isOverdue && !t.isCompleted).toList();

  void add(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void setCompleted(Task task, bool completed) {
    task.status = completed ? TaskStatus.completed : TaskStatus.scheduled;
    notifyListeners();
  }

  void remove(Task task) {
    _tasks.remove(task);
    notifyListeners();
  }

  void toggleCompleted(Task task) {
    task.status = task.isCompleted
        ? TaskStatus.scheduled
        : TaskStatus.completed;
    notifyListeners();
  }

  void update(
    Task task, {
    String? taskName,
    DateTime? deadline,
    bool? isHighPriority,
    TaskCategory? category,
    String? location,
    Duration? duration,
  }) {
    if (taskName != null) task.taskName = taskName;
    if (deadline != null) task.deadline = deadline;
    if (isHighPriority != null) task.isHighPriority = isHighPriority;
    if (category != null) task.category = category;
    if (location != null) task.location = location;
    if (duration != null) task.duration = duration;
    notifyListeners();
  }
}
