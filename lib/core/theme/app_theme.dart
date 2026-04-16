import 'package:flutter/material.dart';

class AppColors {
  static const bg     = Color(0xFF0F1117);
  static const surf   = Color(0xFF1A1D27);
  static const card   = Color(0xFF21253A);
  static const border = Color(0x14FFFFFF); // rgba(255,255,255,0.08)
  static const accent = Color(0xFF7C6EF7);
  static const green  = Color(0xFF4FD1A0);
  static const warn   = Color(0xFFF5A623);
  static const danger = Color(0xFFE24B4A);
  static const muted  = Color(0xFF8B90A0);
  static const text   = Color(0xFFF0F0F0);
}

class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      surface: AppColors.surf,
      error: AppColors.danger,
    ),
    fontFamily: 'Inter',
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: AppColors.text),
      titleLarge:     TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: AppColors.text),
      titleMedium:    TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.text),
      bodyMedium:     TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.text),
      bodySmall:      TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.muted),
      labelSmall:     TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.muted),
    ),
    cardTheme: CardThemeData(
      color: AppColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border, width: 0.5),
      ),
    ),
  );
}
