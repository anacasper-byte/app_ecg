class ECGReading {
  final String deviceId;
  final double lead1Mv;
  final double lead2Mv;
  final double heartRate;
  final DateTime ts;

  ECGReading({
    required this.deviceId,
    required this.lead1Mv,
    required this.lead2Mv,
    required this.heartRate,
    required this.ts,
  });

  factory ECGReading.fromJson(Map<String, dynamic> json) {
    return ECGReading(
      deviceId: json["device_id"] ?? "N/A",
      lead1Mv: (json["lead1_mv"] ?? 0).toDouble(),
      lead2Mv: (json["lead2_mv"] ?? 0).toDouble(),
      heartRate: (json["heart_rate"] ?? 0).toDouble(),
      ts: DateTime.fromMillisecondsSinceEpoch((json["time_data"] * 1000).round()),
    );
  }
}
