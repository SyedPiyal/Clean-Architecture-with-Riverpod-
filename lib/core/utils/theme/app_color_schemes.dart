import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppColorSchemes {
  /// Light theme ColorScheme
  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.primaryLight,
    onSecondary: AppColors.white,
    error: AppColors.error,
    onError: AppColors.white,
    background: AppColors.backgroundLight,
    onBackground: AppColors.textLight,
    surface: AppColors.white,
    onSurface: AppColors.textLight,
  );

  /// Dark theme ColorScheme
  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.primaryLight,
    onSecondary: AppColors.white,
    error: AppColors.error,
    onError: AppColors.white,
    background: AppColors.backgroundDark,
    onBackground: AppColors.textDark,
    surface: Color(0xFF1E1E1E),
    onSurface: AppColors.textDark,
  );
}
