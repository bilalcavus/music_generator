import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

ThemeData buildAppTheme(Brightness brightness) {
  final bool isDark = brightness == Brightness.dark;
  final palette = isDark ? AppColors.dark : AppColors.light;

  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    scaffoldBackgroundColor: Colors.transparent,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: AppColors.neonPink,
      onPrimary: Colors.white,
      secondary: AppColors.neonPurple,
      onSecondary: Colors.white,
      tertiary: AppColors.neonBlue,
      onTertiary: Colors.white,
      error: Colors.redAccent,
      onError: Colors.white,
      background: palette.background,
      onBackground: palette.textPrimary,
      surface: palette.surface,
      onSurface: palette.textPrimary,
    ),
    textTheme: GoogleFonts.interTextTheme(),
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      displayColor: palette.textPrimary,
      bodyColor: palette.textSecondary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: base.textTheme.titleLarge?.copyWith(
        color: palette.textPrimary,
        fontWeight: FontWeight.w700,
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: palette.glass,
      selectedColor: AppColors.neonPink.withOpacity(isDark ? 0.35 : 0.25),
      labelStyle: TextStyle(
        color: palette.textSecondary,
        fontWeight: FontWeight.w600,
      ),
    ),
    sliderTheme: base.sliderTheme.copyWith(
      trackHeight: 4,
      activeTrackColor: AppColors.neonPink,
      inactiveTrackColor: palette.outline,
      thumbColor: AppColors.neonPink,
      overlayColor: AppColors.neonPink.withOpacity(0.15),
    ),
    dialogTheme: base.dialogTheme.copyWith(
      backgroundColor: palette.surface.withOpacity(isDark ? 0.9 : 0.95),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: palette.outline),
      ),
    ),
    inputDecorationTheme: base.inputDecorationTheme.copyWith(
      filled: true,
      fillColor: palette.glass,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide(color: palette.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide(color: palette.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: const BorderSide(color: AppColors.neonPink, width: 1.6),
      ),
      hintStyle: TextStyle(color: palette.textSecondary.withOpacity(0.7)),
    ),
  );
}
