import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/nav.dart';
import 'state/task_store.dart';
import '/themes/app_colors.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => TaskStore(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(primary: AppColors.electricBlue),
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: AppColors.silverDark,
          displayColor: AppColors.silverDark,
        ),
        // put your cursorColor / other settings back here
      ),
      home: NavigationPill(),
    );
  }
}
