import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key, required this.cameraOn, required this.onToggle});
  final bool cameraOn;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => ListView(
    key: const ValueKey('scan-list'),
    padding: const EdgeInsets.all(18),
    children: [
      sectionTitle('AI LIVE SCAN', action: 'YOLOv8-Waste'),
      const SizedBox(height: 13),
      Container(
        height: 340,
        decoration: BoxDecoration(
          color: const Color(0xFF233439),
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [Color(0xFF173A37), Color(0xFF71877A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.recycling_rounded,
              color: Colors.white.withValues(alpha: .12),
              size: 170,
            ),
            Positioned(
              left: 30,
              top: 74,
              right: 30,
              bottom: 65,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF77F1BF), width: 2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: appPill(
                    cameraOn ? 'PET BOTTLE · 96.8%' : 'เล็งกล้องไปที่ขยะ',
                    forest,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              child: Text(
                cameraOn ? 'AI กำลังวิเคราะห์…' : 'AI CAMERA READY',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      recentRow(
        Icons.auto_awesome,
        'AI YOLOv8 ตรวจจับวัตถุ',
        cameraOn ? 'พลาสติก PET' : 'พร้อมเริ่มสแกน',
        cameraOn ? 'ความมั่นใจ 96.8%' : 'รองรับขยะ 8 ประเภท',
        cameraOn ? '+30' : '',
        pale,
      ),
      const SizedBox(height: 14),
      FilledButton.icon(
        key: const ValueKey('scan-action'),
        onPressed: () {
          onToggle();
          if (!cameraOn) {
            showAppMessage(
              context,
              'ตรวจพบขวดพลาสติก PET · น้ำหนักประมาณ 0.8 กก.',
            );
          }
        },
        icon: Icon(cameraOn ? Icons.check_circle_outline : Icons.camera_alt),
        label: Text(cameraOn ? 'บันทึกผลการสแกน' : 'เริ่มสแกนขยะ'),
        style: primaryButtonStyle,
      ),
      const SizedBox(height: 9),
      OutlinedButton.icon(
        onPressed: () => showAppMessage(context, 'เลือกภาพจากอัลบั้ม'),
        icon: const Icon(Icons.photo_library_outlined),
        label: const Text('เลือกภาพจากอัลบั้ม'),
        style: OutlinedButton.styleFrom(
          foregroundColor: forest,
          minimumSize: const Size.fromHeight(46),
          side: const BorderSide(color: Color(0xFFD9E6E1)),
        ),
      ),
    ],
  );
}
