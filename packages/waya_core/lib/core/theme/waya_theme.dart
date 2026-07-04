import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'waya_colors.dart';

class WayaTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: WayaColors.primary,
        primary: WayaColors.primary,
        secondary: WayaColors.secondary,
        error: WayaColors.error,
        surface: WayaColors.background,
      ),
      textTheme: GoogleFonts.montserratTextTheme(),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: WayaColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
