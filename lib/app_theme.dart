import 'package:flutter/material.dart';

class AppTheme {
  // Brand colors
  static const _brand = Color(0xFF0E7A3E); // UAE green
  static const _bgLight = Color(0xFFF5F6F2); // light sand
  static const _cardLight = Colors.white;

  // ------------ LIGHT THEME ------------
  static ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _brand,
      brightness: Brightness.light,
      background: _bgLight,
      surface: _cardLight,
    ),
    scaffoldBackgroundColor: _bgLight,
    fontFamily: 'Poppins',

    // Typography
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(height: 1.35),
    ),

    // AppBar / Nav
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: _bgLight,
      foregroundColor: Colors.black87,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      height: 64,
      indicatorShape: StadiumBorder(),
    ),

    // Cards / Inputs
    cardTheme: const CardThemeData(
      color: _cardLight,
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

    // Polished controls
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: _brand,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        side: BorderSide(color: _brand.withOpacity(.4)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),
    iconTheme: IconThemeData(color: Colors.black.withOpacity(.75)),
    dividerColor: Colors.black12,
  );

  // ------------ DARK THEME ------------
  static const _bgDark = Color(0xFF121212);
  static const _surfaceDark = Color(0xFF1E1E1E);

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _brand,
      brightness: Brightness.dark,
      background: _bgDark,
      surface: _surfaceDark,
    ),
    scaffoldBackgroundColor: _bgDark,
    fontFamily: 'Poppins',

    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(height: 1.35),
    ),

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: _bgDark,
      foregroundColor: Colors.white,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      height: 64,
      indicatorShape: StadiumBorder(),
    ),

    cardTheme: const CardThemeData(
      color: _surfaceDark,
      elevation: 1,
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _surfaceDark,
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: _brand,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        side: BorderSide(color: Colors.white.withOpacity(.25)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),
    iconTheme: IconThemeData(color: Colors.white.withOpacity(.85)),
    dividerColor: Colors.white12,
  );
}