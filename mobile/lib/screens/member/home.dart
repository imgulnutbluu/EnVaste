import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onScan, required this.onHistory});
  final VoidCallback onScan;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(18, 16, 18, 26),
    children: [
      _welcomeCard(),
      const SizedBox(height: 18),
      _scanHero(onScan),
      const SizedBox(height: 23),
      sectionTitle('สถิติสะสมของคุณ', action: 'ประจำเดือนนี้'),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: metricCard(Icons.send_rounded, '47 ครั้ง', 'ส่งข้อมูลแล้ว'),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: metricCard(Icons.scale_rounded, '12.4 กก.', 'น้ำหนักรวม'),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: metricCard(
              Icons.emoji_events_outlined,
              '#23',
              'ผู้พิทักษ์โลก',
            ),
          ),
        ],
      ),
      const SizedBox(height: 23),
      sectionTitle('กิจกรรมใกล้คุณ', action: 'ดูทั้งหมด', onTap: onHistory),
      const SizedBox(height: 10),
      activityCard(
        icon: Icons.waves_rounded,
        title: 'โครงการคืนความสะอาดเจ้าพระยา',
        location: 'ท่ามหาราช · กรุงเทพฯ',
        distance: '650 ม.',
        participants: '840 อาสาสมัครเข้าร่วม',
        color: const Color(0xFFDBF5EA),
      ),
      const SizedBox(height: 10),
      activityCard(
        icon: Icons.park_rounded,
        title: 'สวนรถไฟ Zero-Waste Urban Forest',
        location: 'จตุจักร · กรุงเทพฯ',
        distance: '2.4 กม.',
        participants: 'รับสมัครถึง 28 ต.ค.',
        color: const Color(0xFFE7ECFF),
      ),
      const SizedBox(height: 23),
      sectionTitle(
        'ส่งข้อมูลล่าสุด',
        action: 'ประวัติทั้งหมด',
        onTap: onHistory,
      ),
      const SizedBox(height: 10),
      recentRow(
        Icons.recycling_rounded,
        'พลาสติก PET',
        '0.8 กก.',
        'อนุมัติแล้ว · วันนี้ 10:14 น.',
        '+80',
        mint,
      ),
      const SizedBox(height: 9),
      recentRow(
        Icons.local_drink_outlined,
        'ขวดแก้ว',
        '1.2 กก.',
        'รอตรวจสอบ · เมื่อวานนี้',
        '~120',
        pale,
      ),
    ],
  );
}

Widget _welcomeCard() => Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: appShadow,
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: mint,
            child: Icon(Icons.wb_sunny_outlined, color: forest),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'สวัสดีตอนเช้า',
                  style: TextStyle(fontSize: 12, color: muted),
                ),
                Text(
                  'สมหญิง สดใสใจดี',
                  style: TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: mint,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '☆  2,840 คะแนน',
              style: TextStyle(
                color: forest,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 14),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: pale,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(Icons.eco_rounded, color: forest, size: 17),
            SizedBox(width: 8),
            Text(
              'ECO GUARDIAN  ·  LEVEL 3',
              style: TextStyle(
                color: ink,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
            Spacer(),
            Text(
              'อีก 160 คะแนนสู่ Level 4',
              style: TextStyle(
                color: forest,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);

Widget _scanHero(VoidCallback onScan) => Container(
  padding: const EdgeInsets.all(19),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xFF00694E), Color(0xFF119D73)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(21),
    boxShadow: [
      BoxShadow(
        color: forest.withValues(alpha: .18),
        blurRadius: 18,
        offset: const Offset(0, 8),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          appPill('AI COMPUTER VISION', Colors.white.withValues(alpha: .18)),
          const SizedBox(width: 8),
          const Icon(Icons.circle, color: Color(0xFF7FF0C1), size: 9),
          const SizedBox(width: 5),
          const Text(
            'พร้อมวิเคราะห์',
            style: TextStyle(color: Colors.white, fontSize: 11),
          ),
        ],
      ),
      const SizedBox(height: 13),
      const Text(
        'สแกนขยะเลย!',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: 24,
        ),
      ),
      const SizedBox(height: 4),
      const Text(
        'ใช้ AI YOLOv8 ตรวจจับและประเมินน้ำหนักทันที',
        style: TextStyle(color: Color(0xFFE3FFF4), fontSize: 13),
      ),
      const SizedBox(height: 17),
      SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: onScan,
          icon: const Icon(Icons.photo_camera_outlined),
          label: const Text('เปิดกล้องตรวจจับขยะ'),
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: forest,
            minimumSize: const Size.fromHeight(47),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    ],
  ),
);
