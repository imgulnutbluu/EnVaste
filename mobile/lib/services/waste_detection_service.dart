import 'dart:convert';

import 'package:http/http.dart' as http;

class WasteDetection {
  const WasteDetection({
    required this.className,
    required this.confidence,
    required this.bbox,
  });

  final String className;
  final double confidence;
  final Map<String, double> bbox;

  factory WasteDetection.fromJson(Map<String, dynamic> json) {
    final rawBbox = json['bbox'];
    if (rawBbox is! Map<String, dynamic>) {
      throw const FormatException('ผลตรวจจับไม่มีข้อมูลกรอบวัตถุ');
    }

    return WasteDetection(
      className: json['class_name'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      bbox: rawBbox.map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      ),
    );
  }
}

class WasteDetectionService {
  WasteDetectionService({required this.baseUrl, http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Future<List<WasteDetection>> detect({
    required List<int> imageBytes,
    required String filename,
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/predict/'),
    )..fields['conf'] = '0.4';
    request.files.add(
      http.MultipartFile.fromBytes('file', imageBytes, filename: filename),
    );

    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    final body = jsonDecode(response.body);
    if (body is! Map<String, dynamic>) {
      throw const FormatException('รูปแบบผลตอบกลับจาก API ไม่ถูกต้อง');
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(body['detail'] ?? 'เซิร์ฟเวอร์ตรวจจับไม่สำเร็จ');
    }

    final detections = body['detections'];
    if (detections is! List) {
      throw const FormatException('ผลตอบกลับไม่มีรายการวัตถุที่ตรวจพบ');
    }
    return detections
        .map((item) => WasteDetection.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  void close() => _client.close();
}
