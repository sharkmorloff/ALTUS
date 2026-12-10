import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/utils/task_icons.dart';
import '/themes/app_colors.dart';

class TaskMenuScreen extends StatefulWidget {
  const TaskMenuScreen({super.key});

  @override
  State<TaskMenuScreen> createState() {
    return _TaskMenuScreenState();
  }
}

class _TaskMenuScreenState extends State<TaskMenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Text(
                'Task Menu',
                style: GoogleFonts.ubuntu(
                  color: Color(0xFF0080FF),
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: SearchBar(
                hintText: 'Search tasks...',
                backgroundColor: WidgetStateProperty.all(Color(0xFF1E1E1E)),
                leading: Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(Icons.search, color: Color(0xFF0080FF)),
                ),
                textStyle: WidgetStateProperty.all(
                  TextStyle(
                    color: Color(0xFF0080FF),
                    fontFamily: GoogleFonts.ubuntu().fontFamily,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
