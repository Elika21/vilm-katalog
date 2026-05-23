import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // New Color Palette - AB1509 (Deep Red) & FFF7D3 (Cream)
  static const Color primaryRed = Color(0xFFAB1509);
  static const Color primaryCream = Color(0xFFFFF7D3);

  static const Color scaffoldBg = Color(0xFF0A0605);
  static const Color surfaceDark = Color(0xFF1A0F0D);
  static const Color cardDark = Color(0xFF2A1612);
  static const Color cardSoft = Color(0xFF3A1E18);
  static const Color glassBg = Color(0xB32A1612);
  static const Color glassBorder = Color(0x22FFF7D3);

  static const Color accentBlue = Color(0xFFAB1509);
  static const Color accentCrimson = Color(0xFFAB1509);
  static const Color accentPurple = Color(0xFF8B1507);
  static const Color accentGold = Color(0xFFFFF7D3);
  static const Color success = Color.fromARGB(255, 46, 213, 63);

  static const Color textPrimary = Color(0xFFFFF7D3);
  static const Color textSecondary = Color(0xFFE8DCC0);
  static const Color textMuted = Color(0xFF9B8B7A);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0A0605), Color(0xFF1A0F0D), Color(0xFF2A1612)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFAB1509), Color(0xFFD41A0C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient crimsonGradient = LinearGradient(
    colors: [Color(0xFFAB1509), Color(0xFF8B1507)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroOverlay = LinearGradient(
    colors: [Colors.transparent, Color(0xCC0A0605), Color(0xFF0A0605)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData get darkTheme {
    final baseText = GoogleFonts.poppinsTextTheme();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: scaffoldBg,
      primaryColor: accentBlue,
      colorScheme: const ColorScheme.dark(
        primary: accentBlue,
        secondary: accentGold,
        surface: surfaceDark,
        error: accentCrimson,
      ),
      textTheme:
          baseText.apply(bodyColor: textSecondary, displayColor: textPrimary),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
        iconTheme: const IconThemeData(color: textPrimary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardDark,
        hintStyle: const TextStyle(color: textMuted),
        labelStyle: const TextStyle(color: textMuted),
        prefixIconColor: accentBlue,
        suffixIconColor: textMuted,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: accentBlue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: accentCrimson),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          textStyle:
              GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
          elevation: 0,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cardDark,
        contentTextStyle: const TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
