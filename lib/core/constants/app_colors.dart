import 'package:flutter/material.dart';

/// Centralised color palette for light and dark themes.
class AppColors {
  AppColors._();

  static const Color neonPink = Color(0xFFFF1FB8);
  static const Color neonPurple = Color(0xFF7A4CFF);
  static const Color neonBlue = Color(0xFF33D6FF);
  static const Color neonGreen = Color(0xFF4CD964);

  static const darkBgPrimary = Color(0xFF0A0514);
  static const darkBgSecondary = Color(0xFF130C1F);
  static const lightBgPrimary = Color(0xFFF7F5FF);
  static const lightBgSecondary = Color(0xFFEDE6FF);

  static const _glassColorDark = Color(0x19FFFFFF);
  static const _glassColorLight = Color(0x33FFFFFF);

  static const outlineDark = Color(0x33FFFFFF);
  static const outlineLight = Color(0x22000000);

  static const _textPrimaryDark = Colors.white;
  static const _textSecondaryDark = Color(0xFFDAD0FF);

  static const _textPrimaryLight = Color(0xFF16003B);
  static const _textSecondaryLight = Color(0xFF4A3A7A);

  static const surfaceDark = Color(0xFF1E1233);
  static const surfaceLight = Color(0xFFF4F1FF);

  static AppColorScheme dark = const AppColorScheme(
    background: darkBgPrimary,
    backgroundSecondary: darkBgSecondary,
    surface: surfaceDark,
    glass: _glassColorDark,
    outline: outlineDark,
    textPrimary: _textPrimaryDark,
    textSecondary: _textSecondaryDark,
  );

  static AppColorScheme light = const AppColorScheme(
    background: lightBgPrimary,
    backgroundSecondary: lightBgSecondary,
    surface: surfaceLight,
    glass: _glassColorLight,
    outline: outlineLight,
    textPrimary: _textPrimaryLight,
    textSecondary: _textSecondaryLight,
  );
}

/// A lightweight holder used to expose palette values to widgets/themes.
class AppColorScheme {
  const AppColorScheme({
    required this.background,
    required this.backgroundSecondary,
    required this.surface,
    required this.glass,
    required this.outline,
    required this.textPrimary,
    required this.textSecondary,
  });

  final Color background;
  final Color backgroundSecondary;
  final Color surface;
  final Color glass;
  final Color outline;
  final Color textPrimary;
  final Color textSecondary;
}
