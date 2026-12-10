import 'package:flutter/material.dart';

Map<String, IconData> taskIconKeywords = {
  'read': Icons.menu_book,
  'exercise': Icons.fitness_center,
  'run': Icons.directions_run,
  'study': Icons.school,
  'clean': Icons.cleaning_services,
  'sleep': Icons.bedtime,
  'water': Icons.local_drink,
  // ... etc, as many as you want to define
};

IconData getIconForTask(String taskName) {
  String lowerName = taskName.toLowerCase();
  for (var entry in taskIconKeywords.entries) {
    if (lowerName.contains(entry.key)) {
      return entry.value;
    }
  }
  return Icons.task_alt; // fallback if no keyword matches
}
