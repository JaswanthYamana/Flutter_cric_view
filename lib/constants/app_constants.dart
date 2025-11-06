import 'package:flutter/material.dart';

class AppColors {
  // Primary Cricket Green Theme
  static const Color primaryGreen = Color(0xFF1B5E20);
  static const Color primaryGreenLight = Color(0xFF4CAF50);
  static const Color primaryGreenDark = Color(0xFF0D3D14);
  
  // Accent Colors
  static const Color accentOrange = Color(0xFFFF6F00);
  static const Color accentBlue = Color(0xFF0277BD);
  static const Color accentRed = Color(0xFFD32F2F);
  static const Color accentGold = Color(0xFFFFD700);
  
  // Background
  static const Color background = Color(0xFF1E1E1E);
  static const Color backgroundLight = Color(0xFF2D2D2D);
  static const Color cardBackground = Color(0xFF252525);
  
  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color textTertiary = Color(0xFF78909C);
  
  // Functional
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF29B6F6);
  
  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryGreen, primaryGreenLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient darkGradient = LinearGradient(
    colors: [background, backgroundLight],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [cardBackground, backgroundLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppConstants {
  // Match Constants
  static const int defaultOversPerInnings = 20;
  static const int maxWickets = 10;
  static const int ballsPerOver = 6;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);
  
  // Storage Keys
  static const String matchesBoxKey = 'matches';
  static const String currentMatchKey = 'current_match';
  static const String settingsBoxKey = 'settings';
  
  // UI Constants
  static const double borderRadius = 16.0;
  static const double cardElevation = 4.0;
  static const double padding = 16.0;
  static const double largePadding = 24.0;
}

class WicketTypes {
  static const String bowled = 'Bowled';
  static const String caught = 'Caught';
  static const String lbw = 'LBW';
  static const String runOut = 'Run Out';
  static const String stumped = 'Stumped';
  static const String hitWicket = 'Hit Wicket';
  static const String retired = 'Retired';
  
  static List<String> get all => [
    bowled,
    caught,
    lbw,
    runOut,
    stumped,
    hitWicket,
    retired,
  ];
}
