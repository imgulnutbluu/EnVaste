import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';
import '../../shared/auth_widgets.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.initialEmail = '',
    this.notice,
    required this.onAuthenticated,
  });

  final String initialEmail;
  final String? notice;
  final void Function(BuildContext context) onAuthenticated;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'กรุณากรอกอีเมล';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'กรุณากรอกอีเมลให้ถูกต้อง';
    }
    return null;
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    widget.onAuthenticated(context);
  }

  Future<void> _forgotPassword() async {
    final emailController = TextEditingController(text: _emailController.text);
    final email = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('ลืมรหัสผ่าน?'),
        content: TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'อีเมล',
            hintText: 'example@email.com',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('ยกเลิก'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, emailController.text),
            child: const Text('ส่งลิงก์รีเซ็ตรหัสผ่าน'),
          ),
        ],
      ),
    );
    emailController.dispose();
    if (!mounted || email == null) return;
    if (_validateEmail(email) != null) {
      showAppMessage(context, 'กรุณากรอกอีเมลให้ถูกต้อง');
      return;
    }
    showAppMessage(context, 'ส่งคำขอรีเซ็ตรหัสผ่านแล้ว (โหมดตัวอย่าง)');
  }

  void _openRegister() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RegisterScreen(onAuthenticated: widget.onAuthenticated),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      title: const Text(
        'เข้าสู่ระบบ',
        style: TextStyle(color: ink, fontWeight: FontWeight.w800),
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: CircleAvatar(
            backgroundColor: forest,
            child: Icon(Icons.person_outline_rounded, color: Colors.white),
          ),
        ),
      ],
    ),
    body: SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          key: const ValueKey('login-list'),
          padding: const EdgeInsets.fromLTRB(22, 17, 22, 28),
          children: [
            authIntro(
              title: 'ยินดีต้อนรับ',
              description: 'เข้าสู่ระบบสำหรับสมาชิกและอาสาสมัครเพื่อพิทักษ์โลก',
            ),
            if (widget.notice != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F7F0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_outline, color: forest),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.notice!,
                        style: const TextStyle(
                          color: forest,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 29),
            authTextField(
              fieldKey: const ValueKey('login-email'),
              label: 'อีเมล',
              hint: 'example@email.com',
              icon: Icons.mail_outline_rounded,
              controller: _emailController,
              validator: _validateEmail,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'รหัสผ่าน',
                    style: TextStyle(
                      color: ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _forgotPassword,
                  child: const Text(
                    'ลืมรหัสผ่าน?',
                    style: TextStyle(
                      color: forest,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            TextFormField(
              key: const ValueKey('login-password'),
              controller: _passwordController,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _login(),
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'กรุณากรอกรหัสผ่าน' : null,
              decoration: InputDecoration(
                hintText: 'กรอกรหัสผ่าน',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword ? 'แสดงรหัสผ่าน' : 'ซ่อนรหัสผ่าน',
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFF0F1F5)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFF0F1F5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: forest, width: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Checkbox(
                  value: _rememberMe,
                  activeColor: forest,
                  onChanged: (value) =>
                      setState(() => _rememberMe = value ?? false),
                ),
                const Text(
                  'จดจำการเข้าสู่ระบบ',
                  style: TextStyle(fontSize: 12),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => showAppMessage(
                    context,
                    'การเข้าสู่ระบบด้วยชีวมิติจะเปิดใช้เมื่อเชื่อมต่อระบบจริง',
                  ),
                  icon: const Icon(Icons.fingerprint_rounded, size: 19),
                  label: const Text('สแกนนิ้วมือ / ใบหน้า'),
                  style: TextButton.styleFrom(
                    foregroundColor: forest,
                    textStyle: const TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton(
              key: const ValueKey('login-submit'),
              onPressed: _login,
              style: primaryButtonStyle.copyWith(
                minimumSize: const WidgetStatePropertyAll(Size.fromHeight(54)),
              ),
              child: const Text('เข้าสู่ระบบ  →'),
            ),
            const SizedBox(height: 20),
            const Row(
              children: [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('หรือ', style: TextStyle(color: muted)),
                ),
                Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: 13),
            OutlinedButton.icon(
              onPressed: () => showAppMessage(
                context,
                'การเข้าสู่ระบบ Google ยังไม่พร้อมใช้งานในโหมดตัวอย่าง',
              ),
              icon: const Icon(Icons.g_mobiledata_rounded, size: 25),
              label: const Text('ดำเนินการต่อด้วย Google'),
              style: _socialButtonStyle,
            ),
            const SizedBox(height: 9),
            OutlinedButton.icon(
              onPressed: () => showAppMessage(
                context,
                'การเข้าสู่ระบบ Apple ยังไม่พร้อมใช้งานในโหมดตัวอย่าง',
              ),
              icon: const Icon(Icons.apple_rounded, size: 22),
              label: const Text('ดำเนินการต่อด้วย Apple'),
              style: _socialButtonStyle,
            ),
            const SizedBox(height: 14),
            const Center(
              child: Text(
                'ยังไม่มีบัญชีสมาชิก?',
                style: TextStyle(color: muted, fontSize: 13),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                key: const ValueKey('open-register'),
                onPressed: _openRegister,
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text('สร้างบัญชีใหม่'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: forest,
                  backgroundColor: const Color(0xFFE8EDFF),
                  minimumSize: const Size.fromHeight(48),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.verified_user_outlined, color: forest, size: 16),
                SizedBox(width: 6),
                Text(
                  'ข้อมูลการเข้าสู่ระบบจัดเก็บอย่างปลอดภัย',
                  style: TextStyle(color: muted, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

final _socialButtonStyle = OutlinedButton.styleFrom(
  foregroundColor: ink,
  backgroundColor: Colors.white,
  minimumSize: const Size.fromHeight(47),
  side: const BorderSide(color: Color(0xFFF0F1F5)),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
  textStyle: const TextStyle(fontWeight: FontWeight.w600),
);
