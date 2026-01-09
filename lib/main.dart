import 'package:flutter/material.dart';
import 'package:skyline/screens/home_screen.dart';
import 'screens/book_flight_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skyline',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}