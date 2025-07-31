import 'package:flutter/material.dart';


class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF3B82F6); // Blue
  static const Color secondary = Color(0xFFF59E0B); // Orange
  static const Color accent = Color(0xFFA855F7); // Purple
  
  // Learning category colors
  static const Color alphabet = Color(0xFF3B82F6); // Blue
  static const Color numbers = Color(0xFF10B981); // Green
  static const Color shapes = Color(0xFFA855F7); // Purple
  static const Color animals = Color(0xFF84CC16); // Lime
  static const Color dailyLife = Color(0xFFF59E0B); // Orange
  
  // Background and text
  static const Color background = Color(0xFFFAFBFC);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color muted = Color(0xFFF3F4F6);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFAFBFC), Color(0xFFF1F5F9)],
  );
}
