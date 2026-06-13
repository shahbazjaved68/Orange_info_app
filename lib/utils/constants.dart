import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Orange Hub';
  static const String appVersion = '1.0.0';
  
  // Splash Screen
  static const int splashDuration = 4; // seconds
  
  // Colors
  static const Color primaryColor = Color(0xFFFF8C00); // Dark Orange
  static const Color secondaryColor = Color(0xFFFFA500); // Orange
  static const Color accentColor = Color(0xFFFFD700); // Gold
  static const Color backgroundColor = Color(0xFFFFF8F0); // Light cream
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  
  // Text Sizes
  static const double titleSize = 24.0;
  static const double headingSize = 20.0;
  static const double subHeadingSize = 18.0;
  static const double bodySize = 16.0;
  static const double captionSize = 14.0;
  static const double smallTextSize = 12.0;
  
  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Border Radius
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 20.0;
  
  // Card
  static const double cardElevation = 4.0;
  static const double cardImageHeight = 200.0;
  
  // Icons
  static const double iconSizeSmall = 20.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  
  // Animation
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // Section Titles
  static const String detailsTitle = 'Details';
  static const String healthBenefitsTitle = 'Health Benefits';
  static const String locationTitle = 'Available Locations';
  static const String sessionTitle = 'Season';
}
