import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF8F3E7), // nuansa beige kopi
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFF6B4F4F), // warna coklat kopi
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF6B4F4F),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF1C1C1C),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFA1887F),
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF3E3E3E),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );
}