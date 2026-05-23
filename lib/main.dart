import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const HydroMateApp());

class HydroMateApp extends StatelessWidget {
  const HydroMateApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HydroMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00B4D8)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
