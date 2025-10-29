import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/ecg_reading.dart';
import '../services/ecg_api.dart';
import '../widgets/ecg_chart.dart';
import 'dart:async';

class ECGLiveScreen extends StatefulWidget {
  const ECGLiveScreen({super.key});

  @override
  State<ECGLiveScreen> createState() => _ECGLiveScreenState();
}

class _ECGLiveScreenState extends State<ECGLiveScreen> {
  final _api = ECGApi();
  List<ECGReading> _series = [];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadData();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _loadData());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadData() async {
    final data = await _api.fetchSeries();
    setState(() => _series = data);
  }

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('HH:mm:ss');
    return Scaffold(
      appBar: AppBar(title: const Text('Monitoreo en Vivo — ECG')),
      body: _series.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Expanded(child: ECGChart(series: _series)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Última muestra: ${df.format(_series.last.ts)} — HR: ${_series.last.heartRate.toStringAsFixed(1)} bpm",
            ),
          ),
        ],
      ),
    );
  }
}
