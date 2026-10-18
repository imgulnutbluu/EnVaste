import 'package:flutter/material.dart';

import '../../app_colors.dart';
import '../../shared/app_widgets.dart';
import '../../shared/auth_widgets.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.onAuthenticated});

  final void Function(BuildContext context) onAuthenticated;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedPrivacy = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if ((value?.trim() ?? '').isEmpty) return 'กรุณากรอกชื่อ-นามสกุล';
    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'กรุณากรอกอีเมล';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'กรุณากรอกอีเมลให้ถูกต้อง';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final phone = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (!RegExp(r'^[0-9]{9,10}$').hasMatch(phone)) {
      return 'กรุณากรอกเบอร์โทรศัพท์ 9–10 หลัก';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if ((value ?? '').length < 8) return 'รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value != _passwordController.text) return 'รหัสผ่านไม่ตรงกัน';
    return null;
  }

  int get _passwordStrength {
    final password = _passwordController.text;
    if (password.isEmpty) return 0;
    var score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score++;
    return score;
  }

  void _register() {
    final valid = _formKey.currentState!.validate();
    if (!_acceptedPrivacy) {
      showAppMessage(
        context,
        'กรุณายอมรับนโยบายความเป็นส่วนตัวก่อนสมัครสมาชิก',
      );
    }
    if (!valid || !_acceptedPrivacy) return;

    final email = _emailController.text.trim();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(
          initialEmail: email,
          notice: 'สมัครสมาชิกสำเร็จ (โหมดตัวอย่าง) กรุณาเข้าสู่ระบบ',
          onAuthenticated: widget.onAuthenticated,
        ),
      ),
    );
  }

  Future<void> _showPrivacyPolicy() => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('นโยบายความเป็นส่วนตัว'),
      content: const SingleChildScrollView(
        child: Text(
          'EnVaste ใช้ข้อมูลบัญชีและข้อมูลการใช้งานเพื่อให้บริการบันทึกการคัดแยก '
          'จัดการคะแนน และแนะนำกิจกรรม ข้อมูลตำแหน่งจะใช้เมื่อเข้าร่วมกิจกรรม '
          'และสามารถจัดการสิทธิ์ได้จากการตั้งค่าอุปกรณ์ '
          'ตัวอย่างนี้ยังไม่ได้จัดเก็บหรือส่งข้อมูลไปยังบริการภายนอก',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('ปิด'),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      title: const Text(
        'ลงทะเบียน',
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
        child: SingleChildScrollView(
          key: const ValueKey('register-list'),
          padding: const EdgeInsets.fromLTRB(22, 17, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              authBrand(),
              const SizedBox(height: 6),
              const Text(
                'สร้างบัญชีใหม่',
                style: TextStyle(
                  color: ink,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 14),
              authIntro(
                title: 'เข้าร่วมเป็นส่วนหนึ่งของเครือข่ายสีเขียว',
                description: 'ร่วมกับ 3,200+ นักพิทักษ์โลก คัดแยกขยะสะสมแต้ม',
              ),
              const SizedBox(height: 17),
              authTextField(
                fieldKey: const ValueKey('register-name'),
                label: 'ชื่อ-นามสกุล',
                hint: 'ชื่อและนามสกุล',
                icon: Icons.badge_outlined,
                controller: _nameController,
                validator: _validateName,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              authTextField(
                fieldKey: const ValueKey('register-email'),
                label: 'อีเมล',
                hint: 'example@email.com',
                icon: Icons.mail_outline_rounded,
                controller: _emailController,
                validator: _validateEmail,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              authTextField(
                fieldKey: const ValueKey('register-phone'),
                label: 'เบอร์โทรศัพท์',
                hint: '08x-xxx-xxxx',
                icon: Icons.phone_outlined,
                controller: _phoneController,
                validator: _validatePhone,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              authTextField(
                fieldKey: const ValueKey('register-password'),
                label: 'รหัสผ่าน',
                hint: 'อย่างน้อย 8 ตัวอักษร',
                icon: Icons.lock_outline_rounded,
                controller: _passwordController,
                validator: _validatePassword,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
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
              ),
              const SizedBox(height: 8),
              _PasswordStrength(strength: _passwordStrength),
              const SizedBox(height: 12),
              authTextField(
                fieldKey: const ValueKey('register-confirm-password'),
                label: 'ยืนยันรหัสผ่าน',
                hint: 'กรอกรหัสผ่านอีกครั้ง',
                icon: Icons.lock_reset_rounded,
                controller: _confirmPasswordController,
                validator: _validateConfirmPassword,
                obscureText: _obscureConfirmPassword,
                textInputAction: TextInputAction.done,
                suffixIcon: IconButton(
                  tooltip: _obscureConfirmPassword
                      ? 'แสดงรหัสผ่าน'
                      : 'ซ่อนรหัสผ่าน',
                  onPressed: () => setState(
                    () => _obscureConfirmPassword = !_obscureConfirmPassword,
                  ),
                  icon: Icon(
                    _obscureConfirmPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              CheckboxListTile(
                key: const ValueKey('privacy-consent'),
                value: _acceptedPrivacy,
                onChanged: (value) =>
                    setState(() => _acceptedPrivacy = value ?? false),
                activeColor: forest,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: Wrap(
                  children: [
                    const Text('ฉันยอมรับ ', style: TextStyle(fontSize: 12)),
                    GestureDetector(
                      onTap: _showPrivacyPolicy,
                      child: const Text(
                        'เงื่อนไขการให้บริการและนโยบายความเป็นส่วนตัว (PDPA)',
                        style: TextStyle(
                          color: forest,
                          fontSize: 12,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                key: const ValueKey('register-submit'),
                onPressed: _register,
                style: primaryButtonStyle.copyWith(
                  minimumSize: const WidgetStatePropertyAll(
                    Size.fromHeight(54),
                  ),
                ),
                child: const Text('ลงทะเบียน  →'),
              ),
              const SizedBox(height: 14),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'มีบัญชีอยู่แล้ว? ',
                      style: TextStyle(color: muted, fontSize: 13),
                    ),
                    authFooter(
                      text: 'เข้าสู่ระบบ',
                      onPressed: Navigator.of(context).pop,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _PasswordStrength extends StatelessWidget {
  const _PasswordStrength({required this.strength});

  final int strength;

  @override
  Widget build(BuildContext context) {
    final label = switch (strength) {
      0 => 'ระดับความปลอดภัย: กรุณาตั้งรหัสผ่าน',
      1 => 'ระดับความปลอดภัย: อ่อน',
      2 => 'ระดับความปลอดภัย: ปานกลาง',
      3 => 'ระดับความปลอดภัย: ดี',
      _ => 'ระดับความปลอดภัย: ปลอดภัย',
    };
    final color = switch (strength) {
      0 || 1 => const Color(0xFFD36B61),
      2 => const Color(0xFFD6A33E),
      3 => const Color(0xFF58A987),
      _ => forest,
    };

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: appShadow,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'ความปลอดภัยรหัสผ่าน',
                  style: TextStyle(
                    color: muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                label.split(': ').last,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(
              4,
              (index) => Expanded(
                child: Container(
                  height: 6,
                  margin: EdgeInsets.only(right: index == 3 ? 0 : 5),
                  decoration: BoxDecoration(
                    color: index < strength ? color : const Color(0xFFE8EBEF),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
