import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';
import 'task_menu_screen.dart';
import 'dart:ui';

class NavigationPill extends StatefulWidget {
  const NavigationPill({super.key});

  @override
  State<NavigationPill> createState() {
    return _NavigationPillState();
  }
}

class _NavigationPillState extends State<NavigationPill> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IndexedStack(
          index: _selectedIndex,
          children: [
            HomeScreen(),
            CalendarScreen(), // placeholder for now
            TaskMenuScreen(),
          ],
        ),
        Positioned(bottom: 24, left: 24, right: 24, child: _buildNavPill()),
      ],
    );
  }

  Widget _buildNavPill() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: Icon(
                  Icons.home,
                  color: _selectedIndex == 0 ? Color(0xFF0080FF) : Colors.grey,
                ),
                onPressed: () => setState(() => _selectedIndex = 0),
              ),
              IconButton(
                icon: Icon(
                  Icons.calendar_today,
                  color: _selectedIndex == 1 ? Color(0xFF0080FF) : Colors.grey,
                ),
                onPressed: () => setState(() => _selectedIndex = 1),
              ),
              IconButton(
                icon: Icon(
                  Icons.list_alt,
                  color: _selectedIndex == 2 ? Color(0xFF0080FF) : Colors.grey,
                ),
                onPressed: () => setState(() => _selectedIndex = 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
