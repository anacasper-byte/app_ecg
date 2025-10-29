import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ecg_reading.dart';

class ECGApi {
  final String baseUrl;
  final Duration timeout;

  ECGApi({
    this.baseUrl = "http://10.248.17.63:8000",
    this.timeout = const Duration(seconds: 3),
  });

  Uri _seriesUri() => Uri.parse("$baseUrl/series");

  Future<List<ECGReading>> fetchSeries() async {
    final resp = await http.get(_seriesUri()).timeout(timeout);
    if (resp.statusCode != 200) throw Exception("Error HTTP ${resp.statusCode}");
    final body = jsonDecode(resp.body);
    if (body is! List) return [];
    return body.map((e) => ECGReading.fromJson(e)).toList();
  }
}
