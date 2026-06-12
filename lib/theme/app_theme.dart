import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color accent = Color(0xFFFFC107);
  static const Color background = Color(0xFFF1F8E9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color cardShadow = Color(0x1A000000);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: accent,
          background: background,
          surface: surface,
        ),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        cardTheme: CardTheme(
          color: surface,
          elevation: 2,
          shadowColor: cardShadow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: primary, width: 2),
          ),
          labelStyle: const TextStyle(fontFamily: 'Cairo', color: textSecondary),
          hintStyle: const TextStyle(fontFamily: 'Cairo', color: textSecondary),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
          displayMedium: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
          displaySmall: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
          headlineLarge: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
          headlineMedium: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
          headlineSmall: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
          titleLarge: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
          titleMedium: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
          titleSmall: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(fontFamily: 'Cairo'),
          bodyMedium: TextStyle(fontFamily: 'Cairo'),
          bodySmall: TextStyle(fontFamily: 'Cairo'),
          labelLarge: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
        ),
      );
}
