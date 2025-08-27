import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFDD6000);
  static const Color secondary = Color(0xFF7C878E);
  static const Color background = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF7C878E);
  static const Color success = Color(0xFF28A745);
  static const Color error = Color(0xFFDC3545);
  static const Color warning = Color(0xFFFFC107);
  static const Color cardBackground = Color(0xFFFAFAFA);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFDD6000), Color(0xFFFF8C00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}