import 'package:flutter/material.dart';

class AppTheme {
  // Palette
  static const Color bg = Color(0xFF0F1117);
  static const Color surface = Color(0xFF1A1D27);
  static const Color surfaceHigh = Color(0xFF222535);
  static const Color accent = Color(0xFF3B82F6);       // electric blue
  static const Color accentGlow = Color(0x333B82F6);
  static const Color success = Color(0xFF22C55E);
  static const Color successGlow = Color(0x2222C55E);
  static const Color textPrimary = Color(0xFFEFF1F7);
  static const Color textSecondary = Color(0xFF8A8FA8);
  static const Color border = Color(0xFF2A2D3E);
  static const Color divider = Color(0xFF1E2132);

  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          background: bg,
          surface: surface,
          primary: accent,
          onPrimary: Colors.white,
          onSurface: textPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontFamily: 'Rajdhani',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: textPrimary,
          ),
          iconTheme: IconThemeData(color: textSecondary),
        ),
        dividerColor: divider,
        useMaterial3: true,
      );
}
