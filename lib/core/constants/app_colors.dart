import 'package:flutter/material.dart';

/// App Colors - Liquid Glass Theme
/// Primary: Purple (#6C5CE7), Secondary: Dark Blue (#0F0F1E)
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryLight = Color(0xFF8B7FED);
  static const Color primaryDark = Color(0xFF5849C4);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF0F0F1E);
  static const Color secondaryLight = Color(0xFF1A1A2E);
  static const Color secondaryDark = Color(0xFF0A0A14);

  // Background Colors
  static const Color background = Color(0xFF0F0F1E);
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceLight = Color(0xFF252540);
  
  // Glass Effect Colors
  static const Color glass = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color glassHighlight = Color(0x0DFFFFFF);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB3FFFFFF);
  static const Color textTertiary = Color(0x80FFFFFF);
  static const Color textDisabled = Color(0x4DFFFFFF);

  // Status Colors
  static const Color success = Color(0xFF00D9A3);
  static const Color error = Color(0xFFFF6B6B);
  static const Color warning = Color(0xFFFFA94D);
  static const Color info = Color(0xFF4ECDC4);

  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF6C5CE7),
    Color(0xFF00D9A3),
    Color(0xFFFF6B6B),
    Color(0xFFFFA94D),
    Color(0xFF4ECDC4),
    Color(0xFF8B7FED),
  ];

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [secondary, secondaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [glass, Color(0x0DFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
