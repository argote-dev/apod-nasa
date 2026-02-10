import 'package:flutter/material.dart';

class AppTheme {

  final Brightness brightness;
  final Color accentColor;

  AppTheme({
    this.brightness = Brightness.dark,
    this.accentColor = const Color(0xFF0B3D91)
  });

  ThemeData getTheme() {
    return ThemeData(
      colorSchemeSeed: accentColor,
      brightness: brightness
    );
  }
}