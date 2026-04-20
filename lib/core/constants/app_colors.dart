import 'package:flutter/material.dart';

/// Palette de couleurs premium NexaAI.
/// Thème sombre avec accents électriques bleu / cyan / violet.
class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF050B18);
  static const Color surface = Color(0xFF0D1628);
  static const Color surfaceElevated = Color(0xFF111E35);
  static const Color cardBackground = Color(0xFF0F1A2E);

  // Accents primaires
  static const Color electricBlue = Color(0xFF2979FF);
  static const Color cyan = Color(0xFF00E5FF);
  static const Color violet = Color(0xFF7C3AED);
  static const Color neonPurple = Color(0xFFAB5CF7);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [electricBlue, violet],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF050B18), Color(0xFF0D1628), Color(0xFF050B18)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF111E35), Color(0xFF0D1628)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Textes
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0xFF8B9DC3);
  static const Color textMuted = Color(0xFF4A5B7A);

  // Bordures
  static const Color border = Color(0xFF1E2D4A);
  static const Color borderGlow = Color(0xFF2979FF);

  // États
  static const Color success = Color(0xFF00C896);
  static const Color error = Color(0xFFFF4D6D);
  static const Color warning = Color(0xFFFFB347);
}
