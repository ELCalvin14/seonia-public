import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppThemeConfig {
  static ThemeData buildTheme() {
    final textTheme = ThemeData.light().textTheme;
    return ThemeData(
      scaffoldBackgroundColor: AppColors.turquoise,
      textTheme: GoogleFonts.comicNeueTextTheme(textTheme).copyWith(
        titleLarge: GoogleFonts.fredoka(
          textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.teal,
      ).copyWith(secondary: AppColors.turquoiseDark),
    );
  }
}
