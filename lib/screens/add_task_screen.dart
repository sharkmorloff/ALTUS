import 'package:flutter/material.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';
import '/themes/app_colors.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() {
    return _AddTaskScreenState();
  }
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _taskNameController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _taskNameController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  // ignore: unused_element
  DateTime? get _combinedDeadline {
    if (_selectedDate == null) return null;
    final time =
        _selectedTime ?? TimeOfDay(hour: 23, minute: 59); // default end-of-day
    return DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      time.hour,
      time.minute,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Column(
        children: [
          TextField(
            controller: _taskNameController,
            decoration: InputDecoration(labelText: 'Task Name'),
          ),
          ElevatedButton(
            onPressed: _pickDate,
            child: Text(
              _selectedDate == null
                  ? 'Choose Deadline Date'
                  : 'Date: ${_selectedDate!.month}/${_selectedDate!.day}/${_selectedDate!.year}',
              style: GoogleFonts.ubuntu(color: AppColors.silverDark),
            ),
          ),
          ElevatedButton(
            onPressed: _pickTime,
            child: Text(
              _selectedTime == null
                  ? 'Choose Deadline Time (optional)'
                  : 'Time: ${_selectedTime!.format(context)}',
              style: GoogleFonts.ubuntu(color: AppColors.silverDark),
            ),
          ),
        ],
      ),
    );
  }
}
