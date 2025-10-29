import 'package:flutter/material.dart';
import 'patient_list_screen.dart';
import 'ecg_live_screen.dart';
import 'ecg_history_screen.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Panel de Monitoreo ECG')),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        children: [
          _buildCard(context, 'Pacientes', Icons.people, PatientListScreen()),
          _buildCard(context, 'Monitoreo en Vivo', Icons.monitor_heart, ECGLiveScreen()),
          _buildCard(context, 'Historial ECG', Icons.history, ECGHistoryScreen()),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext ctx, String title, IconData icon, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => page)),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 60, color: Colors.redAccent),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
