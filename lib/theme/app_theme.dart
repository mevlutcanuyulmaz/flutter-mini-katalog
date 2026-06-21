import 'package:flutter/material.dart';

// Uygulama genel teması ve renkleri.
class AppTheme {
  static const Color primary = Color(0xFF4F46E5);
  static const Color background = Color(0xFFF6F7FB);
  static const Color textDark = Color(0xFF111827);

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: primary,
      scaffoldBackgroundColor: background,
    );
    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: textDark,
        centerTitle: false,
      ),
    );
  }
}
