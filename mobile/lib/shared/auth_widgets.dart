import 'package:flutter/material.dart';

import '../app_colors.dart';

Widget authBrand() => Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    const Icon(Icons.eco_rounded, size: 18, color: forest),
    const SizedBox(width: 5),
    Text(
      'ENVASTE PLATFORM',
      style: TextStyle(
        color: forest,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.1,
      ),
    ),
  ],
);

Widget authIntro({required String title, required String description}) =>
    Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF2FF),
        borderRadius: BorderRadius.circular(17),
        boxShadow: appShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF74F0C0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '◒  ENVASTE PLATFORM',
              style: TextStyle(
                color: forest,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: .7,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: ink,
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(color: muted, fontSize: 13)),
        ],
      ),
    );

Widget authTextField({
  Key? fieldKey,
  required String label,
  required String hint,
  required IconData icon,
  required TextEditingController controller,
  required String? Function(String?) validator,
  TextInputType? keyboardType,
  bool obscureText = false,
  Widget? suffixIcon,
  TextInputAction? textInputAction,
  ValueChanged<String>? onChanged,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      label,
      style: const TextStyle(
        color: ink,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    ),
    const SizedBox(height: 5),
    TextFormField(
      key: fieldKey,
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      textInputAction: textInputAction,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFF68766F), size: 21),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: Color(0xFFAAB8B0), fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFF0F1F5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: forest, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD04A4A)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD04A4A), width: 1.4),
        ),
      ),
    ),
  ],
);

Widget authFooter({required String text, required VoidCallback onPressed}) =>
    TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(color: forest, fontWeight: FontWeight.w700),
      ),
    );
