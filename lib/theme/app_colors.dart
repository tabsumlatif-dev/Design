import 'package:flutter/material.dart';

class AppColors {
  // Primary colors - Food-friendly palette
  static const Color softOrange = Color(0xFFFF8A65); // Warm orange
  static const Color warmBeige = Color(0xFFF5E6D3); // Warm beige
  static const Color darkGreen = Color(0xFF2E7D32); // Dark green accent
  
  // Additional colors
  static const Color lightOrange = Color(0xFFFFB88C);
  static const Color cream = Color(0xFFFFF8F0);
  static const Color lightGreen = Color(0xFF66BB6A);
  
  // Neutral colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color darkGray = Color(0xFF424242);
  static const Color mediumGray = Color(0xFF757575);
  static const Color lightGray = Color(0xFFE0E0E0);
  static const Color backgroundGray = Color(0xFFF5F5F5);
  
  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFF9800);
  
  // Gradient colors
  static const LinearGradient warmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [softOrange, lightOrange, warmBeige],
  );
  
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [softOrange, lightOrange],
  );
}

