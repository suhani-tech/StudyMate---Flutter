import 'package:flutter/material.dart';

/// Centralized pastel color palette for StudyMate.
/// Keeping every color in one place makes it easy to re-theme the whole
/// app (e.g. for the Dark Mode toggle seen in the Settings wireframe)
/// without hunting through every screen file.
class AppColors {
  AppColors._(); // prevent instantiation

  // Primary brand colors (from the Splash / Login button color)
  static const Color primary = Color(0xFF6C5CE7); // indigo-violet
  static const Color primaryDark = Color(0xFF4834D4);
  static const Color primaryLight = Color(0xFF9C93F5);

  // Pastel accents used across dashboard cards, tags, and folders
  static const Color pastelLavender = Color(0xFFEDEBFF);
  static const Color pastelPink = Color(0xFFFFE3EE);
  static const Color pastelBlue = Color(0xFFE1F2FF);
  static const Color pastelMint = Color(0xFFE0F8EE);
  static const Color pastelCream = Color(0xFFFFF6E3);
  static const Color pastelPeach = Color(0xFFFFE9DE);

  // Neutral / text colors
  static const Color textPrimary = Color(0xFF2D2A4A);
  static const Color textSecondary = Color(0xFF8A87A3);
  static const Color textHint = Color(0xFFB4B1C8);
  static const Color background = Color(0xFFFBFAFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE7E4F7);

  // Priority tag colors (seen on To-Do / Home task chips)
  static const Color highPriority = Color(0xFFFF6B81);
  static const Color mediumPriority = Color(0xFFFFB443);
  static const Color lowPriority = Color(0xFF4CD6B4);

  // Progress ring colors (Home + Progress screens)
  static const Color ringPurple = Color(0xFF9B8CFF);
  static const Color ringBlue = Color(0xFF5FC9F8);
  static const Color ringGreen = Color(0xFF4CD6B4);

  // Soft shadow color used on all elevated cards
  static Color cardShadow = const Color(0xFF6C5CE7).withOpacity(0.08);
}
