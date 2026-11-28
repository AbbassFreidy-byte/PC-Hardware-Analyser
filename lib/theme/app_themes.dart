import 'package:flutter/material.dart';
import 'app_theme_colors.dart';

class ThemeManager {
  static final List<AppThemeColors> _themes = [
    AppThemeColors(
      accent: const Color(0xFFD6FF62),
      card: const Color(0xFF111B23),
      background: const Color(0xFF030B10),
    ),

    AppThemeColors(
      accent: Colors.blue,
      card: const Color(0xFF1A2230),
      background: const Color(0xFF0A1018),
    ),

    AppThemeColors(
      accent: Colors.redAccent,
      card: const Color(0xFF291717),
      background: const Color(0xFF120808),
    ),

    AppThemeColors(
      accent: Colors.purpleAccent,
      card: const Color(0xFF22182D),
      background: const Color(0xFF0D0815),
    ),
  ];
  static int themeSize() => _themes.length;
  static AppThemeColors getTheme(int index) {
    return _themes[index];
  }
}