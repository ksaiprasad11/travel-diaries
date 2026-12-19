import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Travel Diaries heritage-inspired color palette and typography.
class AppTheme {
  AppTheme._();

  static const Color deepCharcoal = Color(0xFF171A18);
  static const Color heritageCream = Color(0xFFF5F0E6);
  static const Color mutedTerracotta = Color(0xFFB66D4D);
  static const Color forestGreen = Color(0xFF405B49);
  static const Color warmGold = Color(0xFFC7A66A);
  static const Color cardSurface = Color(0xFFFAF7F0);
  static const Color subtleBorder = Color(0xFFE2D9C8);
  static const Color mutedText = Color(0xFF5A5E5B);

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme();
    final displayFont = GoogleFonts.playfairDisplayTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: heritageCream,
      colorScheme: const ColorScheme.light(
        primary: mutedTerracotta,
        secondary: forestGreen,
        tertiary: warmGold,
        surface: cardSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: deepCharcoal,
        outline: subtleBorder,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: displayFont.displayLarge?.copyWith(
          color: deepCharcoal,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: displayFont.displayMedium?.copyWith(
          color: deepCharcoal,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: displayFont.headlineMedium?.copyWith(
          color: deepCharcoal,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: displayFont.titleLarge?.copyWith(
          color: deepCharcoal,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: deepCharcoal,
          height: 1.5,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: mutedText,
          height: 1.45,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: heritageCream,
        foregroundColor: deepCharcoal,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: deepCharcoal,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: subtleBorder),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardSurface,
        indicatorColor: mutedTerracotta.withValues(alpha: 0.16),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: mutedTerracotta,
            );
          }
          return GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: mutedText,
          );
        }),
      ),
    );
  }
}
