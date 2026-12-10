import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../state/task_store.dart';

class OverdueTasks extends StatelessWidget {
  const OverdueTasks({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TaskStore>();
    final overdueTasks = store.overdue;

    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: overdueTasks.isEmpty
            ? _buildAltoState()
            : _buildOverdueList(overdueTasks, store),
      ),
    );
  }

  Widget _buildAltoState() {
    return Column(
      children: [
        const Icon(
          Icons.self_improvement,
          color: Colors.blue,
          size: 48,
        ), // placeholder for Alto
        const SizedBox(height: 8),
        Text(
          'You are meeting your deadlines!',
          style: GoogleFonts.ubuntu(color: const Color(0xFF0080FF)),
        ),
      ],
    );
  }

  Widget _buildOverdueList(List<Task> tasks, TaskStore store) {
    return Column(
      children: [
        Text(
          'Overdue:',
          style: GoogleFonts.ubuntu(
            color: const Color(0xFF0080FF),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        ...tasks.map(
          (task) => CheckboxListTile(
            value: task.isCompleted,
            secondary: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
            ),
            title: Text(
              task.taskName,
              style: const TextStyle(color: Colors.red),
            ),
            onChanged: (v) => store.setCompleted(task, v ?? false),
          ),
        ),
      ],
    );
  }
}
