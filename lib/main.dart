import 'package:flutter/material.dart';
import 'src/views/login_screen.dart';
import 'src/views/dashboard_screen.dart';

void main() {
  runApp(const ECGApp());
}

class ECGApp extends StatelessWidget {
  const ECGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ECG Monitor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

