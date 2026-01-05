import 'package:flutter/material.dart';

class AppColors {
  // Warna dari dokumen SE-07-01
  static const Color primary = Color(0xFF2F6BFF);
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textMain = Color(0xFF0F172A);
  static const Color muted = Color(0xFF64748B);
  static const Color danger = Color(0xFFEF4444);
}

class AppTypography {
  // Tipografi dari dokumen SE-07-01
  static const TextStyle title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600, // SemiBold
    color: AppColors.textMain,
  );
  
  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400, // Regular
    color: AppColors.textMain,
  );
}