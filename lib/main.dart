import 'package:flutter/material.dart';

import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GolodenApp());
}

class GolodenApp extends StatelessWidget {
  const GolodenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Профиль и отчёты',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const ProfileScreen(),
    );
  }
}
