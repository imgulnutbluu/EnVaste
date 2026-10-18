import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';

class ImpactScreen extends StatelessWidget {
  const ImpactScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text(
        'ผลกระทบของคุณ',
        style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 23),
      ),
      const SizedBox(height: 5),
      const Text('ทุกการคัดแยกช่วยให้โลกน่าอยู่ขึ้น'),
      const SizedBox(height: 17),
      Row(
        children: [
          Expanded(
            child: metricCard(Icons.scale_outlined, '12.4 กก.', 'ขยะที่คัดแยก'),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: metricCard(Icons.eco_outlined, '18.6 กก.', 'ลด CO₂e'),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: metricCard(
              Icons.water_drop_outlined,
              '8,300 ล.',
              'ประหยัดน้ำ',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: metricCard(Icons.stars_rounded, '2,840', 'คะแนนสะสม'),
          ),
        ],
      ),
      const SizedBox(height: 18),
      appCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ขยะที่คัดแยกในแต่ละเดือน',
              style: TextStyle(color: ink, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 150,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(7, (i) {
                  const values = [62.0, 86.0, 74.0, 105.0, 92.0, 128.0, 113.0];
                  const labels = [
                    'พ.ค.',
                    'มิ.ย.',
                    'ก.ค.',
                    'ส.ค.',
                    'ก.ย.',
                    'ต.ค.',
                    '',
                  ];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 24,
                        height: values[i],
                        decoration: BoxDecoration(
                          color: i > 4 ? forest : const Color(0xFFDDE6FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        labels[i],
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      appCard(
        child: Column(
          children: [
            compositionRow('ขวดพลาสติก PET', '42%', const Color(0xFF008461)),
            compositionRow('ขวดแก้ว', '22%', const Color(0xFF6E7894)),
            compositionRow('กระดาษและกล่อง', '20%', const Color(0xFF31AE83)),
            compositionRow('กระป๋องโลหะ', '16%', const Color(0xFF9AC7B5)),
          ],
        ),
      ),
    ],
  );
}
