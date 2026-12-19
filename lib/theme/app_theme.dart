import 'package:flutter/material.dart';

/// All colors, shadows and the app theme live here, so the design stays
/// consistent on every screen.
class AppTheme {
  AppTheme._();

  // ----- Color palette -----
  static const Color navy = Color(0xFF142B4A); // primary
  static const Color blue = Color(0xFF2563EB); // secondary
  static const Color royalBlue = Color(0xFF1E40AF); // mid-gradient stop
  static const Color background = Color(0xFFF4F7FB);
  static const Color lightBlue = Color(0xFFDBEAFE); // accent
  static const Color greyText = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color danger = Color(0xFFDC2626);

  // ----- Shadows -----
  static const List<BoxShadow> softShadow = [
    BoxShadow(color: Color(0x14142B4A), blurRadius: 18, offset: Offset(0, 6)),
  ];
  static const List<BoxShadow> hoverShadow = [
    BoxShadow(color: Color(0x29142B4A), blurRadius: 26, offset: Offset(0, 12)),
  ];

  // ----- Gradient used by headers and the main statistics card -----
  static const LinearGradient headerGradient = LinearGradient(
    colors: [navy, royalBlue, blue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(seedColor: blue).copyWith(
      primary: navy,
      secondary: blue,
      surface: Colors.white,
      onSurface: navy,
      error: danger,
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );
    const buttonPadding = EdgeInsets.symmetric(horizontal: 24, vertical: 16);
    const buttonText = TextStyle(fontWeight: FontWeight.w600, fontSize: 15);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: blue,
        foregroundColor: Colors.white,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: navy,
          side: const BorderSide(color: border),
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: lightBlue,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
