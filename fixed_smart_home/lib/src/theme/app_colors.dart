import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF4B44B2);
  
  // Secondary Colors
  static const Color secondary = Color(0xFFFF6584);
  static const Color secondaryLight = Color(0xFFFF8FA5);
  static const Color secondaryDark = Color(0xFFE54B6B);
  
  // Background Colors
  static const Color background = Color(0xFFF5F7FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF1E1E2C);
  static const Color darkCard = Color(0xFF2D2D44);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF2D3748);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textLight = Color(0xFFA0AEC0);
  static const Color textWhite = Color(0xFFFFFFFF);
  
  // Device Colors
  static const Color lightOn = Color(0xFFFFD93D);
  static const Color lightOff = Color(0xFFE2E8F0);
  static const Color acOn = Color(0xFF4FD1C5);
  static const Color acOff = Color(0xFFE2E8F0);
  static const Color tvOn = Color(0xFF9F7AEA);
  static const Color tvOff = Color(0xFFE2E8F0);
  static const Color fanOn = Color(0xFF63B3ED);
  static const Color fanOff = Color(0xFFE2E8F0);
  
  // Temperature Colors
  static const Color tempCold = Color(0xFF63B3ED);
  static const Color tempNormal = Color(0xFF48BB78);
  static const Color tempWarm = Color(0xFFED8936);
  static const Color tempHot = Color(0xFFF56565);
  
  // Status Colors
  static const Color success = Color(0xFF48BB78);
  static const Color warning = Color(0xFFED8936);
  static const Color error = Color(0xFFF56565);
  static const Color info = Color(0xFF4299E1);
  
  // Gradient Backgrounds
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF9D97FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF7FAFC)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFFFF6584), Color(0xFFFFD93D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient coolGradient = LinearGradient(
    colors: [Color(0xFF4FD1C5), Color(0xFF63B3ED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Room Colors
  static const Color livingRoom = Color(0xFF6C63FF);
  static const Color bedroom = Color(0xFF9F7AEA);
  static const Color kitchen = Color(0xFFED8936);
  static const Color bathroom = Color(0xFF4FD1C5);
  static const Color garage = Color(0xFF718096);
}
