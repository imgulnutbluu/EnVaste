import 'package:flutter/material.dart';

const forest = Color(0xFF007653);
const ink = Color(0xFF17243A);
const muted = Color(0xFF69766F);
const canvas = Color(0xFFF6F7FE);
const pale = Color(0xFFE9EEFF);
const mint = Color(0xFFB9F4DE);

const appShadow = [
  BoxShadow(color: Color(0x100B2A3B), blurRadius: 15, offset: Offset(0, 4)),
];

final primaryButtonStyle = FilledButton.styleFrom(
  backgroundColor: forest,
  foregroundColor: Colors.white,
  minimumSize: const Size.fromHeight(48),
  textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
);
