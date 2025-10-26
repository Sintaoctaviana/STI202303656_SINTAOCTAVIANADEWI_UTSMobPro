// lib/main.dart
import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const MyEventPlanner());
}

class MyEventPlanner extends StatelessWidget {
  const MyEventPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Event Planner',
      debugShowCheckedModeBanner: false,
      home: const DashboardPage(),
    );
  }
}
