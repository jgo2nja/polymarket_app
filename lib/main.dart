import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

void main() {
  runApp(const SkewApp());
}

class SkewApp extends StatelessWidget {
  const SkewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skew',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        // Outer scaffold is black; the constrained column carries its own bg
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const DashboardScreen(),
    );
  }
}
