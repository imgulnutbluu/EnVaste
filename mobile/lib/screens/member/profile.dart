import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onLogout});

  final VoidCallback onLogout;
  @override
  Widget build(BuildContext context) => ListView(
    key: const ValueKey('profile-list'),
    padding: const EdgeInsets.all(18),
    children: [
      appCard(
        child: Column(
          children: [
            const CircleAvatar(
              radius: 38,
              backgroundColor: mint,
              child: Icon(Icons.person_rounded, color: forest, size: 40),
            ),
            const SizedBox(height: 10),
            const Text(
              'สมหญิง สดใสใจดี',
              style: TextStyle(
                color: ink,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
            const Text('สมาชิก Eco Guardian · Level 3'),
            const SizedBox(height: 15),
            appPill('2,840 ECO POINTS', mint),
          ],
        ),
      ),
      const SizedBox(height: 15),
      menuRow(context, Icons.location_on_outlined, 'พื้นที่และกิจกรรม'),
      menuRow(context, Icons.workspace_premium_outlined, 'รางวัลของฉัน'),
      menuRow(context, Icons.notifications_none, 'การแจ้งเตือน'),
      menuRow(context, Icons.privacy_tip_outlined, 'ความเป็นส่วนตัว'),
      menuRow(
        context,
        Icons.help_outline_rounded,
        'ช่วยเหลือและคำถามที่พบบ่อย',
      ),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        onPressed: onLogout,
        icon: const Icon(Icons.logout_rounded),
        label: const Text('ออกจากระบบ'),
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFBD4545),
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: Color(0xFFF1CDCD)),
        ),
      ),
    ],
  );
}

Widget menuRow(BuildContext context, IconData icon, String title) => Padding(
  padding: const EdgeInsets.only(bottom: 8),
  child: Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(14),
    child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => showAppMessage(context, title),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Icon(icon, color: forest),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: ink, fontWeight: FontWeight.w700),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: muted),
          ],
        ),
      ),
    ),
  ),
);
