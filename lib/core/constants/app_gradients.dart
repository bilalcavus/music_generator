import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Common gradients used across the app to ensure consistent neon language.
class AppGradients {
  AppGradients._();

  static const LinearGradient darkBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF170030),
      Color(0xFF050009),
    ],
  );

  static const LinearGradient lightBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF2EAFF),
    ],
  );

  static const LinearGradient neonPrimary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.neonPink,
      AppColors.neonPurple,
    ],
  );

  static const LinearGradient neonSecondary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.neonBlue,
      AppColors.neonPurple,
    ],
  );

  static const LinearGradient glassHighlight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x33FFFFFF),
      Color(0x11000000),
    ],
  );
}
