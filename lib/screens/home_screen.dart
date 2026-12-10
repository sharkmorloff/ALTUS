import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import '/widgets/most_pressing_activities_widget.dart';
import '/widgets/suggested_tasks_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import '/widgets/overdue_widget.dart';
import '/themes/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  late DateTime _now;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String getGreeting() {
    int hour = _now.hour;
    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 18) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    String dateFormat = 'EEEE, MMMM d';
    String timeFormat = 'h:mm a';
    String formattedDate = DateFormat(dateFormat).format(_now);
    String formattedTime = DateFormat(timeFormat).format(_now);
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            Text(
              getGreeting(),
              style: GoogleFonts.ubuntu(
                color: Color(0xFF0080FF),
                fontSize: 45,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              height: MediaQuery.of(context).size.height / 9,
              decoration: BoxDecoration(
                color: Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  '$formattedDate $formattedTime',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.ubuntu(
                    color: Color(0xFF0080FF),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            PressingActivities(),
            SizedBox(height: 12),
            SuggestedTasks(),
            SizedBox(height: 12),
            OverdueTasks(),
          ],
        ),
      ),
    );
  }
}
