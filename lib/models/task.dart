class Task {
  String id;
  String taskName;
  DateTime deadline;
  bool isHighPriority;
  TaskCategory category;
  TaskStatus status;
  String? location;
  Duration? duration;

  Task({
    required this.taskName,
    required this.deadline,
    required this.isHighPriority,
    required this.category,
    this.status = TaskStatus.draft,
    this.location,
    this.duration,
  }) : id = DateTime.now().millisecondsSinceEpoch.toString();

  bool get isOverdue => deadline.isBefore(DateTime.now());
  bool get isCompleted => status == TaskStatus.completed;
}

enum TaskCategory { work, school, hygiene, exercise, cognitive, family, relax }

enum TaskStatus { draft, scheduled, completed }
