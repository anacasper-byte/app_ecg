import 'package:flutter/material.dart';

class ECGHistoryScreen extends StatelessWidget {
  const ECGHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historial de ECG')),
      body: const Center(
        child: Text(
          'Aquí se mostrará el historial de registros ECG.',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

