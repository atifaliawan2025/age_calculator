import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color purple = Color(0xFF6C3CE0);
  static const Color blue = Color(0xFF3B82F6);
  static const Color indigo = Color(0xFF5B4BFF);
  static const Color deepNavy = Color(0xFF0F172A);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purple, indigo, blue],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7C4DFF), Color(0xFF4F8CFF)],
  );
}
