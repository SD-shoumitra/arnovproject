import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const ConsumerGuardianApp());
}

class ConsumerGuardianApp extends StatelessWidget {
  const ConsumerGuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Consumer Guardian BD',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      home: const HomeScreen(),
    );
  }
}
