import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF0B0D12);
  static const Color surface = Color(0xFF141821);
  static const Color surfaceElevated = Color(0xFF1C2230);
  static const Color primaryRed = Color(0xFFE8002D);
  static const Color successGreen = Color(0xFF00D26A);
  static const Color warningAmber = Color(0xFFFFB800);
  static const Color textMuted = Color(0xFF8E96A8);
  static const Color borderSubtle = Color(0x1AFFFFFF);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primaryRed,
        surface: surface,
      ),
    );
  }
}
