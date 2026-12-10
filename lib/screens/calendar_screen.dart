import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/themes/app_colors.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() {
    return _CalendarScreenState();
  }
}

class _CalendarScreenState extends State<CalendarScreen> {
  double _pixelsPerHour = 60.0;
  double _basePixelsPerHour = 60.0;
  DateTime _today = DateTime.now();

  @override
  void initState() {
    super.initState();
  }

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
                'Your Calendar',
                style: GoogleFonts.ubuntu(
                  color: AppColors.electricBlue,
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 24, // Example for 24 hours
                itemBuilder: (context, index) {
                  return Container(
                    height: _pixelsPerHour,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '${index.toString().padLeft(2, '0')}:00',
                      style: GoogleFonts.ubuntu(color: AppColors.electricBlue),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//GestureDetector

