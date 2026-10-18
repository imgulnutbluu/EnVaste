import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});
  final entries = const [
    (
      'พลาสติก PET',
      '0.8 กก.',
      '+80 คะแนน',
      'อนุมัติแล้ว · วันนี้ 10:14 น.',
      Icons.recycling_rounded,
      mint,
    ),
    (
      'ขวดแก้ว',
      '1.2 กก.',
      '~120 คะแนน',
      'รอตรวจสอบ · 27 ต.ค. 09:20 น.',
      Icons.local_drink_outlined,
      pale,
    ),
    (
      'กระดาษลัง',
      '2.4 กก.',
      '+96 คะแนน',
      'อนุมัติแล้ว · 25 ต.ค. 14:38 น.',
      Icons.inventory_2_outlined,
      Color(0xFFFFF0D5),
    ),
    (
      'กระป๋องอะลูมิเนียม',
      '0.35 กก.',
      '+70 คะแนน',
      'อนุมัติแล้ว · 22 ต.ค. 08:42 น.',
      Icons.recycling_outlined,
      mint,
    ),
  ];

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text(
        'ประวัติการสแกน',
        style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 23),
      ),
      const SizedBox(height: 5),
      const Text('ติดตามผลการตรวจสอบและคะแนนสะสมของคุณ'),
      const SizedBox(height: 17),
      Row(
        children: [
          Expanded(
            child: metricCard(Icons.recycling, '47 ครั้ง', 'รายการทั้งหมด'),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: metricCard(Icons.stars_rounded, '2,840', 'คะแนนสะสม'),
          ),
        ],
      ),
      const SizedBox(height: 17),
      for (final e in entries) ...[
        recentRow(e.$5, e.$1, e.$2, e.$4, e.$3, e.$6),
        const SizedBox(height: 10),
      ],
    ],
  );
}
