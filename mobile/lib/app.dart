import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'screens/auth/login_screen.dart';
import 'screens/member/history.dart';
import 'screens/member/home.dart';
import 'screens/member/impact.dart';
import 'screens/member/profile.dart';
import 'screens/member/scan.dart';
import 'shared/app_widgets.dart';

class EnVasteApp extends StatelessWidget {
  const EnVasteApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'EnVaste',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: canvas,
      colorScheme: ColorScheme.fromSeed(seedColor: forest),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: ink,
          fontWeight: FontWeight.w800,
          height: 1.15,
        ),
        titleLarge: TextStyle(
          color: ink,
          fontWeight: FontWeight.w800,
          height: 1.2,
        ),
        titleMedium: TextStyle(
          color: ink,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ),
        bodyMedium: TextStyle(color: muted, height: 1.35),
      ),
    ),
    home: LoginScreen(onAuthenticated: openMemberApp),
  );
}

void openMemberApp(BuildContext context) {
  Navigator.of(
    context,
  ).pushReplacement(MaterialPageRoute<void>(builder: (_) => const AppShell()));
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selected = 0;
  bool _cameraOn = false;

  static const _titles = [
    'หน้าหลัก',
    'ประวัติ',
    'สแกนขยะ',
    'ผลกระทบ',
    'โปรไฟล์',
  ];

  void _select(int index) => setState(() => _selected = index);

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil<void>(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(onAuthenticated: openMemberApp),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onScan: () => _select(2), onHistory: () => _select(1)),
      const HistoryScreen(),
      ScanScreen(
        cameraOn: _cameraOn,
        onToggle: () => setState(() => _cameraOn = !_cameraOn),
      ),
      const ImpactScreen(),
      ProfileScreen(onLogout: _logout),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: forest,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.eco_rounded,
                color: Colors.white,
                size: 21,
              ),
            ),
            const SizedBox(width: 9),
            Text(
              _titles[_selected],
              style: const TextStyle(
                color: ink,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'การแจ้งเตือน',
            onPressed: () =>
                showAppMessage(context, 'คุณไม่มีการแจ้งเตือนใหม่'),
            icon: const Icon(Icons.notifications_none_rounded, color: ink),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: mint,
              child: Icon(Icons.person_rounded, color: forest, size: 20),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selected, children: screens),
      bottomNavigationBar: NavigationBar(
        height: 70,
        selectedIndex: _selected,
        backgroundColor: Colors.white,
        indicatorColor: mint,
        onDestinationSelected: _select,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'หน้าหลัก',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_rounded),
            label: 'ประวัติ',
          ),
          NavigationDestination(
            icon: Icon(Icons.document_scanner_outlined),
            selectedIcon: Icon(Icons.document_scanner_rounded),
            label: 'สแกน',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            label: 'ผลกระทบ',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            label: 'โปรไฟล์',
          ),
        ],
      ),
    );
  }
}
