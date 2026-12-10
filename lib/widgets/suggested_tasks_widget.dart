import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../state/task_store.dart';

class SuggestedTasks extends StatelessWidget {
  const SuggestedTasks({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TaskStore>();
    final suggested = getSuggestedTasks(store);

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
              'Suggested Tasks:',
              style: GoogleFonts.ubuntu(
                color: const Color(0xFF0080FF),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            if (suggested.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('Complete some tasks and suggestions will appear.'),
              ),
            ...suggested.map(
              (task) => ListTile(
                title: Text(task.taskName),
                subtitle: Text(task.category.name),
                trailing: IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => store.add(
                    Task(
                      taskName: task.taskName,
                      // stand-in deadline; see note below
                      deadline: DateTime.now().add(const Duration(days: 1)),
                      isHighPriority: task.isHighPriority,
                      category: task.category,
                      location: task.location,
                      duration: task.duration,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Task> getSuggestedTasks(TaskStore store) {
    final active = store.active;
    final activeNames = active.map((t) => t.taskName.toLowerCase()).toSet();
    final activeCategories = active.map((t) => t.category).toSet();

    // Past (completed) tasks, one per name, skipping anything already active
    final seen = <String>{};
    final past = store.tasks.where((t) => t.isCompleted).where((t) {
      final name = t.taskName.toLowerCase();
      return !activeNames.contains(name) && seen.add(name);
    }).toList();

    // Tasks in the same category as what you're doing now come first
    past.sort((a, b) {
      final aAligned = activeCategories.contains(a.category);
      final bAligned = activeCategories.contains(b.category);
      if (aAligned == bAligned) return 0;
      return aAligned ? -1 : 1;
    });

    return past.take(3).toList();
  }
}
