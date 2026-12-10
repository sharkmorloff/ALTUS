import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../state/task_store.dart';

class PressingActivities extends StatelessWidget {
  const PressingActivities({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TaskStore>();
    final pressing = getMostPressingTasks(store.active);

    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Most Pressing:',
              style: GoogleFonts.ubuntu(
                color: const Color(0xFF0080FF),
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            ...pressing.map(
              (task) => CheckboxListTile(
                value: task.isCompleted,
                title: Text(task.taskName),
                onChanged: (v) => store.setCompleted(task, v ?? false),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int mostPressingWeight(Task task) {
    if (task.isOverdue) {
      return 0;
    }
    int daysRemaining = task.deadline.difference(DateTime.now()).inDays;
    int taskPoints = switch (daysRemaining) {
      7 => 1,
      6 => 2,
      5 => 3,
      4 => 4,
      3 => 5,
      2 => 6,
      1 => 7,
      0 => 8,
      _ => 0,
    };

    if (task.isHighPriority == true) {
      taskPoints += 5;
    }

    return taskPoints;
  }

  List<Task> getMostPressingTasks(List<Task> activeTasks) {
    final sorted = [...activeTasks];
    sorted.sort((a, b) {
      if (a.isOverdue != b.isOverdue) return a.isOverdue ? -1 : 1;
      return mostPressingWeight(b).compareTo(mostPressingWeight(a));
    });
    return sorted.take(3).toList();
  }
}
