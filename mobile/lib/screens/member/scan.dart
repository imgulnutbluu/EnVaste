import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import '../../app_colors.dart';
import '../../services/waste_detection_service.dart';
import '../../shared/app_widgets.dart';

String get _apiBaseUrl {
  const configuredUrl = String.fromEnvironment('API_BASE_URL');
  if (configuredUrl.isNotEmpty) return configuredUrl;
  if (kIsWeb && Uri.base.host.isNotEmpty) {
    return Uri(scheme: 'http', host: Uri.base.host, port: 8000).toString();
  }
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    return 'http://10.0.2.2:8000';
  }
  return 'http://127.0.0.1:8000';
}

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key, this.detectionService, this.imagePicker});

  final WasteDetectionService? detectionService;
  final ImagePicker? imagePicker;

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  late final WasteDetectionService _detectionService;
  late final ImagePicker _imagePicker;
  XFile? _selectedImage;
  Uint8List? _imageBytes;
  List<WasteDetection>? _detections;
  bool _isAnalyzing = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _detectionService =
        widget.detectionService ?? WasteDetectionService(baseUrl: _apiBaseUrl);
    _imagePicker = widget.imagePicker ?? ImagePicker();
  }

  @override
  void dispose() {
    if (widget.detectionService == null) _detectionService.close();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final image = await _imagePicker.pickImage(source: source);
      if (image == null) return;
      final bytes = await image.readAsBytes();
      if (!mounted) return;
      setState(() {
        _selectedImage = image;
        _imageBytes = bytes;
        _detections = null;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = 'เปิดรูปภาพไม่ได้: $error');
    }
  }

  Future<void> _analyzeImage() async {
    final image = _selectedImage;
    final bytes = _imageBytes;
    if (image == null || bytes == null) {
      setState(() => _error = 'กรุณาเลือกรูปภาพก่อนเริ่มวิเคราะห์');
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _error = null;
      _detections = null;
    });
    try {
      final detections = await _detectionService.detect(
        imageBytes: bytes,
        filename: image.name,
      );
      if (!mounted) return;
      setState(() => _detections = detections);
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _error = error is http.ClientException
            ? 'ติดต่อ AI ไม่ได้ที่ ${_detectionService.baseUrl} กรุณาเปิด API บนคอมพิวเตอร์และเชื่อมต่อเครือข่ายเดียวกัน'
            : 'เชื่อมต่อ AI ไม่สำเร็จ: $error',
      );
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  bool get _supportsCamera =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Widget build(BuildContext context) => ListView(
    key: const ValueKey('scan-list'),
    padding: const EdgeInsets.all(18),
    children: [
      sectionTitle('AI WASTE SCAN', action: 'YOLOv8'),
      const SizedBox(height: 13),
      Container(
        height: 300,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFF233439),
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [Color(0xFF173A37), Color(0xFF71877A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: _imageBytes == null
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.recycling_rounded,
                      color: Colors.white70,
                      size: 92,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'เลือกรูปขยะเพื่อเริ่มทดลอง AI',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              )
            : Image.memory(
                _imageBytes!,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
              ),
      ),
      const SizedBox(height: 14),
      if (_isAnalyzing) ...[
        const LinearProgressIndicator(color: forest),
        const SizedBox(height: 10),
        const Center(child: Text('AI กำลังวิเคราะห์ภาพ…')),
      ],
      if (_error != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            _error!,
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      if (_detections != null) _buildResults(_detections!),
      FilledButton.icon(
        key: const ValueKey('scan-action'),
        onPressed: _isAnalyzing ? null : _analyzeImage,
        icon: const Icon(Icons.auto_awesome),
        label: const Text('เริ่มวิเคราะห์ภาพ'),
        style: primaryButtonStyle,
      ),
      const SizedBox(height: 9),
      OutlinedButton.icon(
        onPressed: _isAnalyzing ? null : () => _pickImage(ImageSource.gallery),
        icon: const Icon(Icons.photo_library_outlined),
        label: const Text('เลือกรูปจากอัลบั้ม'),
        style: OutlinedButton.styleFrom(
          foregroundColor: forest,
          minimumSize: const Size.fromHeight(46),
          side: const BorderSide(color: Color(0xFFD9E6E1)),
        ),
      ),
      if (_supportsCamera) ...[
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _isAnalyzing ? null : () => _pickImage(ImageSource.camera),
          icon: const Icon(Icons.camera_alt_outlined),
          label: const Text('ถ่ายภาพ'),
          style: OutlinedButton.styleFrom(
            foregroundColor: forest,
            minimumSize: const Size.fromHeight(46),
            side: const BorderSide(color: Color(0xFFD9E6E1)),
          ),
        ),
      ],
    ],
  );

  Widget _buildResults(List<WasteDetection> detections) {
    if (detections.isEmpty) {
      return const Card(
        child: ListTile(
          leading: Icon(Icons.search_off, color: muted),
          title: Text('ไม่พบวัตถุในภาพนี้'),
          subtitle: Text('ลองเลือกรูปขยะที่เห็นชัดและมีแสงเพียงพอ'),
        ),
      );
    }

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ตรวจพบ ${detections.length} รายการ',
              style: const TextStyle(
                color: ink,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            for (final detection in detections)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.recycling_rounded, color: forest),
                title: Text(detection.className),
                subtitle: Text(
                  'ความมั่นใจ ${(detection.confidence * 100).toStringAsFixed(1)}%',
                ),
              ),
            const Text(
              'ผลนี้เป็นการทดลองจาก AI ไม่ใช่การชั่งน้ำหนักหรือบันทึกคะแนนจริง',
              style: TextStyle(color: muted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
