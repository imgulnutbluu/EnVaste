import 'dart:convert';

import 'package:envaste_mobile/services/waste_detection_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('uploads an image and parses detections from the API', () async {
    final client = MockClient((request) async {
      expect(request.method, 'POST');
      expect(request.url.toString(), 'http://localhost:8000/predict/');
      expect(
        request.headers['content-type'],
        startsWith('multipart/form-data;'),
      );
      expect(request.body, contains('sample.jpg'));
      return http.Response(
        jsonEncode({
          'success': true,
          'filename': 'sample.jpg',
          'total_detected': 1,
          'detections': [
            {
              'class_name': 'plastic',
              'confidence': 0.968,
              'bbox': {'xmin': 10, 'ymin': 20, 'xmax': 100, 'ymax': 150},
            },
          ],
        }),
        200,
      );
    });
    final service = WasteDetectionService(
      baseUrl: 'http://localhost:8000',
      client: client,
    );

    final detections = await service.detect(
      imageBytes: [1, 2, 3],
      filename: 'sample.jpg',
    );

    expect(detections, hasLength(1));
    expect(detections.single.className, 'plastic');
    expect(detections.single.confidence, 0.968);
    expect(detections.single.bbox['xmax'], 100);
    service.close();
  });

  test('reports API errors to the caller', () async {
    final service = WasteDetectionService(
      baseUrl: 'http://localhost:8000',
      client: MockClient(
        (_) async => http.Response.bytes(
          utf8.encode(jsonEncode({'detail': 'รองรับเฉพาะไฟล์ JPG และ PNG'})),
          400,
          headers: {'content-type': 'application/json; charset=utf-8'},
        ),
      ),
    );

    await expectLater(
      service.detect(imageBytes: [1], filename: 'sample.webp'),
      throwsA(
        isA<Exception>().having(
          (error) => error.toString(),
          'message',
          contains('รองรับเฉพาะไฟล์ JPG และ PNG'),
        ),
      ),
    );
    service.close();
  });
}
