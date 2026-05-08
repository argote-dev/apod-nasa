import 'package:flutter/material.dart';

class AppTheme {
  // NASA Official Colors
  static const Color nasaBlue = Color(0xFF0B3D91);
  static const Color nasaRed = Color(0xFFFC3D21);
  static const Color spaceBlack = Color(0xFF0B0B0B);
  static const Color starWhite = Color(0xFFF1F1F1);

  final Brightness brightness;

  AppTheme({
    this.brightness = Brightness.dark,
  });

  ThemeData getTheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: nasaBlue,
      brightness: brightness,
      primary: nasaBlue,
      secondary: nasaRed,
      surface: brightness == Brightness.dark ? spaceBlack : starWhite,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: brightness,
      scaffoldBackgroundColor: colorScheme.surface,
      visualDensity: VisualDensity.adaptivePlatformDensity,

      // Scrollbar Theme for Web/Desktop
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(colorScheme.primary.withAlpha(128)),
        radius: const Radius.circular(8),
        thickness: WidgetStateProperty.all(8),
        interactive: true,
      ),

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerHighest.withAlpha(76), // ~0.3 opacity
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: colorScheme.outline.withAlpha(51), // ~0.2 opacity
          ),
        ),
      ),

      // Text Theme
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          height: 1.6,
        ),
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: nasaBlue,
          foregroundColor: Colors.white,
          minimumSize: const Size(120, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}