import 'package:app_cidadao_digital/screens/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cidadão Digital',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.blue.shade800,
          secondary: Colors.blueAccent,
          surface: Color(0xFFF3F4F6),
          primaryContainer: Colors.white,
          error: Colors.red.shade700
        ),
      ),
      home: const LoginScreen(),
    );
  }
}