import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors - Modernized Palette
  static const Color neonGreen = Color(0xFF00E5FF); // Vibrant Cyan acting as primary
  static const Color neonBlue = Color(0xFF4A90e2); // Deep sky blue
  static const Color neonPurple = Color(0xFF8A2BE2); // Soft Violet
  static const Color backgroundDark = Color(0xFF0B0D17); // Deep Slate
  static const Color surfaceDark = Color(0xFF1A1D2E); // Lighter Slate for glass effect
  static const Color errorColor = Color(0xFFFF3366); // Modern soft red

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: neonGreen,
        secondary: neonBlue,
        tertiary: neonPurple,
        surface: surfaceDark,
        error: errorColor,
      ),
      textTheme: GoogleFonts.firaCodeTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.firaCode(color: neonGreen, fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.firaCode(color: Colors.white, fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.firaCode(color: Colors.white70),
        bodyMedium: GoogleFonts.firaCode(color: Colors.white70),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.firaCode(
          color: neonGreen,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
        iconTheme: const IconThemeData(color: neonGreen),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceDark.withValues(alpha: 0.6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: neonGreen),
        ),
        labelStyle: const TextStyle(color: Colors.white60),
        hintStyle: const TextStyle(color: Colors.white30),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonGreen,
          foregroundColor: backgroundDark,
          textStyle: GoogleFonts.firaCode(fontWeight: FontWeight.bold),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 8,
          shadowColor: neonGreen.withValues(alpha: 0.4),
        ),
      ),
    );
  }
}
