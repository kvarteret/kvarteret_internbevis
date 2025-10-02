import 'package:flutter/material.dart';

class AppTheme {
  // Light theme is now the default theme
  static ThemeData get theme => lightTheme;

  static ThemeData get lightTheme => _baseTheme.copyWith(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF3E2CC),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color.fromARGB(255, 0, 0, 0),
          secondary: const Color(0xFF1B3A0A),
          tertiary: const Color(0xFF3A4AB5),
        ),
      );

  static ThemeData get darkTheme => _baseTheme.copyWith(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1B3A0A),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF1B3A0A),
          secondary: const Color(0xFFF3E2CC),
          tertiary: const Color(0xFF3A4AB5),
        ),
      );

  static final ThemeData _baseTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Segoe UI',
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[200],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide.none,
      ),
      contentPadding:
          const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
      hintStyle: const TextStyle(
        fontFamily: 'Segoe UI',
        color: Colors.grey,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
