import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      visualDensity: VisualDensity.adaptivePlatformDensity,
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: Color(int.parse("#F3E2CC".substring(1, 7), radix: 16) +
            0xFF000000), // Primary color
        secondary:
            Color(int.parse("#1B3A0A".substring(1, 7), radix: 16) + 0xFF000000),
        tertiary:
            Color(int.parse("#3A4AB5".substring(1, 7), radix: 16) + 0xFF000000),
      ),
      fontFamily: 'Segoe UI', // Segoe font
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white, backgroundColor: Colors.black, // Button text color
          textStyle: TextStyle(
            fontFamily: 'Segoe UI',
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey[200], // Text input background color
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        hintStyle: TextStyle(
          fontFamily: 'Segoe UI',
          color: Colors.grey,
        ),
      ),
    );
  }
}
