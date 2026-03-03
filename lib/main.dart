// lib/main.dart
import 'package:flutter/material.dart';
import 'router/app_router.dart';
import 'utils/theme.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const WellnessWorldApp());
}

class WellnessWorldApp extends StatelessWidget {
  const WellnessWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // Changed from MaterialApp
      title: 'Wellness World',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      routerConfig: router, // Use router instead of home
    );
  }
}
