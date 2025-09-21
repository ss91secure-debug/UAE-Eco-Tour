import 'package:flutter/material.dart';

class AppTheme {
  // brand colors
  static const _brand = Color(0xFF0E7A3E); // deeper UAE green
  static const _bg     = Color(0xFFF5F6F2); // light sand
  static const _card   = Colors.white;

  static ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _brand,
      brightness: Brightness.light,
      background: _bg,
      surface: _card,
    ),
    scaffoldBackgroundColor: _bg,
    fontFamily: 'Poppins',
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(height: 1.35),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: _bg,
      foregroundColor: Colors.black87,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      height: 64,
      indicatorShape: StadiumBorder(),
    ),
    cardTheme: const CardThemeData(
      color: _card,
      elevation: 1,
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    ),
  );
}