import 'package:envaste_mobile/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _scrollTo(
  WidgetTester tester,
  String listKey,
  Finder target, {
  double offset = -450,
}) async {
  final list = find.byKey(ValueKey(listKey));
  for (var attempt = 0; attempt < 6 && !tester.any(target); attempt++) {
    await tester.drag(list, Offset(0, offset));
    await tester.pumpAndSettle();
  }
  expect(target, findsOneWidget);
  await tester.ensureVisible(target);
}

Future<void> _login(WidgetTester tester) async {
  await tester.enterText(
    find.byKey(const ValueKey('login-email')),
    'member@example.com',
  );
  await tester.enterText(
    find.byKey(const ValueKey('login-password')),
    'VasteStrong@2025',
  );
  final submit = find.byKey(const ValueKey('login-submit'));
  await tester.ensureVisible(submit);
  await tester.tap(submit);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('member can log in and open the waste scanner', (tester) async {
    await tester.pumpWidget(const EnVasteApp());

    expect(find.text('ยินดีต้อนรับ'), findsOneWidget);
    await _login(tester);

    expect(find.text('สแกนขยะเลย!'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.document_scanner_outlined));
    await tester.pumpAndSettle();

    expect(find.text('AI WASTE SCAN'), findsOneWidget);
    expect(find.text('เลือกรูปขยะเพื่อเริ่มทดลอง AI'), findsOneWidget);
    await tester.drag(
      find.byKey(const ValueKey('scan-list')),
      const Offset(0, -500),
    );
    await tester.pumpAndSettle();
    final scanButton = find.byKey(const ValueKey('scan-action'));
    await tester.ensureVisible(scanButton);
    await tester.tap(scanButton);
    await tester.pumpAndSettle();

    expect(find.text('กรุณาเลือกรูปภาพก่อนเริ่มวิเคราะห์'), findsOneWidget);
    expect(find.text('เลือกรูปจากอัลบั้ม'), findsOneWidget);
  });

  testWidgets('member can navigate to impact, profile, and log out', (
    tester,
  ) async {
    await tester.pumpWidget(const EnVasteApp());
    await _login(tester);

    await tester.tap(find.byIcon(Icons.insights_outlined));
    await tester.pumpAndSettle();
    expect(find.text('ผลกระทบของคุณ'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline_rounded));
    await tester.pumpAndSettle();
    expect(find.text('สมหญิง สดใสใจดี'), findsOneWidget);

    final logout = find.text('ออกจากระบบ');
    await _scrollTo(tester, 'profile-list', logout);
    await tester.tap(logout);
    await tester.pumpAndSettle();
    expect(find.text('ยินดีต้อนรับ'), findsOneWidget);
  });

  testWidgets('registration validates fields and privacy consent', (
    tester,
  ) async {
    await tester.pumpWidget(const EnVasteApp());
    final openRegister = find.byKey(const ValueKey('open-register'));
    await _scrollTo(tester, 'login-list', openRegister);
    await tester.tap(openRegister);
    await tester.pumpAndSettle();

    expect(find.text('สร้างบัญชีใหม่'), findsOneWidget);
    final submit = find.byKey(const ValueKey('register-submit'));
    await _scrollTo(tester, 'register-list', submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกชื่อ-นามสกุล'), findsOneWidget);

    await _scrollTo(
      tester,
      'register-list',
      find.byKey(const ValueKey('register-name')),
      offset: 450,
    );
    await tester.enterText(
      find.byKey(const ValueKey('register-name')),
      'สมหญิง สดใสใจดี',
    );
    await tester.enterText(
      find.byKey(const ValueKey('register-email')),
      'member@example.com',
    );
    await _scrollTo(
      tester,
      'register-list',
      find.byKey(const ValueKey('register-phone')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('register-phone')),
      '0812345678',
    );
    await tester.enterText(
      find.byKey(const ValueKey('register-password')),
      'VasteStrong@2025',
    );
    await _scrollTo(
      tester,
      'register-list',
      find.byKey(const ValueKey('register-confirm-password')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('register-confirm-password')),
      'WrongPassword123!',
    );
    expect(find.text('ปลอดภัย'), findsOneWidget);

    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await _scrollTo(tester, 'register-list', submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('รหัสผ่านไม่ตรงกัน'), findsOneWidget);
    expect(
      find.text('กรุณายอมรับนโยบายความเป็นส่วนตัวก่อนสมัครสมาชิก'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));

    await tester.enterText(
      find.byKey(const ValueKey('register-confirm-password')),
      'VasteStrong@2025',
    );
    final consent = find.byKey(const ValueKey('privacy-consent'));
    await _scrollTo(tester, 'register-list', consent);
    final consentCheckbox = find.descendant(
      of: consent,
      matching: find.byType(Checkbox),
    );
    await tester.tap(consentCheckbox);
    await tester.pumpAndSettle();

    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 4));
    await _scrollTo(tester, 'register-list', submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('ยินดีต้อนรับ'), findsOneWidget);
    expect(find.text('member@example.com'), findsOneWidget);
  });

  testWidgets('invalid login remains on the login screen', (tester) async {
    await tester.pumpWidget(const EnVasteApp());
    await tester.enterText(
      find.byKey(const ValueKey('login-email')),
      'not-an-email',
    );
    final submit = find.byKey(const ValueKey('login-submit'));
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('กรุณากรอกอีเมลให้ถูกต้อง'), findsOneWidget);
    expect(find.text('สแกนขยะเลย!'), findsNothing);
  });
}
