import 'package:flutter/material.dart';

/// Centralized theme for the Foodie app.
/// All brand colors live here as static consts so any screen can
/// reference `AppTheme.kMustard`, `AppTheme.kTextBlack`, etc.,
/// and `AppTheme.lightTheme` is wired into MaterialApp.
class AppTheme {
  AppTheme._(); // no instances — static access only

  // ===== Core Brand =====
  static const Color kMustard = Color(0xFFF2B33D);       // primary accent – CTA button, price highlights
  static const Color kMustardDark = Color(0xFFD89B2A);    // pressed states, darker accent text
  static const Color kMustardLight = Color(0xFFFBE2A8);   // soft tint – chip backgrounds, subtle highlights

  // ===== Neutrals / Surfaces =====
  static const Color kBeige = Color(0xFFF4F1EC);          // app/page background
  static const Color kOffWhite = Color(0xFFFFFFFF);       // cards, input fields
  static const Color kBorderLight = Color(0xFFE8E4DC);    // hairline borders, dividers

  // ===== Text =====
  static const Color kTextBlack = Color(0xFF1A1A1A);      // headings – "Food Delivery", primary text
  static const Color kTextMuted = Color(0xFF9A9A9A);      // secondary text, hints, captions
  static const Color kTextOnMustard = Color(0xFF3A2A0A);  // text sitting directly on mustard backgrounds

  /// The single source of truth theme used by MaterialApp.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: kBeige,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.light(
        primary: kMustard,
        onPrimary: kTextOnMustard,
        primaryContainer: kMustardLight,
        onPrimaryContainer: kTextOnMustard,
        secondary: kMustardDark,
        onSecondary: kOffWhite,
        secondaryContainer: kMustardLight,
        onSecondaryContainer: kTextOnMustard,
        tertiary: kMustardLight,
        onTertiary: kTextOnMustard,
        surface: kOffWhite,
        onSurface: kTextBlack,
        surfaceContainerHighest: kBeige,
        onSurfaceVariant: kTextMuted,
        outline: kBorderLight,
        outlineVariant: kBorderLight,
        error: Color(0xFFD64545),
        onError: kOffWhite,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: kTextBlack,
          fontSize: 38,
          fontWeight: FontWeight.w800,
          height: 1.1,
        ),
        titleLarge: TextStyle(
          color: kTextBlack,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        bodyMedium: TextStyle(
          color: kTextBlack,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: kTextMuted,
          fontSize: 13,
        ),
        labelLarge: TextStyle(
          color: kTextBlack,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kBeige,
        hintStyle: const TextStyle(color: kTextMuted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kBorderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kBorderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kMustardDark),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kMustard,
          foregroundColor: kTextOnMustard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: kBorderLight),
          foregroundColor: kTextBlack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: kMustardDark,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: kBorderLight,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: kMustardLight,
        labelStyle: const TextStyle(
          color: kTextOnMustard,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: BorderSide.none,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: kMustard,
        linearTrackColor: kMustardLight,
      ),
      cardTheme: CardThemeData(
        color: kOffWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: kBorderLight),
        ),
      ),
    );
  }
}