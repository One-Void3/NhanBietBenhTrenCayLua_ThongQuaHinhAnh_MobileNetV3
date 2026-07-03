import 'package:flutter/material.dart';

// ──────────────────────────────────────────────
// Brand Colors
// ──────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Primary – dark earthy green
  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);

  // Background
  static const Color background = Color(0xFFF5F5F0);
  static const Color surface = Colors.white;

  // Accents
  static const Color brown = Color(0xFF795548);
  static const Color brownLight = Color(0xFFBCAAA4);
  static const Color red = Color(0xFFC62828);
  static const Color redLight = Color(0xFFFFCDD2);
  static const Color greenLight = Color(0xFFC8E6C9);
  static const Color orange = Color(0xFFE65100);
  static const Color orangeLight = Color(0xFFFFE0B2);

  // Status pill colors
  static const Color statusDanger = Color(0xFFE53935);
  static const Color statusHealthy = Color(0xFF43A047);
  static const Color statusWarning = Color(0xFFFB8C00);
  static const Color statusNeutral = Color(0xFF9E9E9E);

  // Text
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textOnPrimary = Colors.white;

  // Misc
  static const Color divider = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1A000000);
}

// ──────────────────────────────────────────────
// Spacing & Sizing
// ──────────────────────────────────────────────
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

class AppRadius {
  AppRadius._();

  static const double card = 16;
  static const double button = 12;
  static const double chip = 20;
  static const double avatar = 12;
}

class AppIconSize {
  AppIconSize._();

  static const double sm = 20;
  static const double md = 24;
  static const double lg = 32;
  static const double xl = 48;
}
