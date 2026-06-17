import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Background layers
  static const Color background = Color(0xFF0D1B2A);
  static const Color surface = Color(0xFF1A2940);
  static const Color surfaceVariant = Color(0xFF243550);
  static const Color cardBorder = Color(0xFF2E4A6E);

  // Brand
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF8B85FF);
  static const Color primaryDark = Color(0xFF4A43CC);

  // Accent
  static const Color accent = Color(0xFF00BFA5);
  static const Color accentLight = Color(0xFF33CCBC);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFFF5252);
  static const Color pending = Color(0xFFFF9800);

  // Text
  static const Color textPrimary = Color(0xFFEEF2FF);
  static const Color textSecondary = Color(0xFF8FA3BF);
  static const Color textMuted = Color(0xFF506A8A);

  // Gradient stops
  static const List<Color> primaryGradient = [primary, Color(0xFF8B5CF6)];
  static const List<Color> accentGradient = [accent, Color(0xFF00897B)];
  static const List<Color> cardGradient = [surface, surfaceVariant];
}
