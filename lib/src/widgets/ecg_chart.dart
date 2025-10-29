import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/ecg_reading.dart';

class ECGChart extends StatelessWidget {
  final List<ECGReading> series;

  const ECGChart({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    final spots = series.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.lead1Mv);
    }).toList();

    return LineChart(
      LineChartData(
        titlesData: const FlTitlesData(show: false),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Colors.redAccent,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: false),
          )
        ],
      ),
    );
  }
}
