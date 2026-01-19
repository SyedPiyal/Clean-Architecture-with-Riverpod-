import 'package:flutter/material.dart';
import 'app_color_schemes.dart';
import 'app_colors.dart';


class AppThemes {
  /// Light ThemeData
  static final ThemeData lightTheme = ThemeData(
    colorScheme: AppColorSchemes.light,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColorSchemes.light.background,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColorSchemes.light.primary,
      foregroundColor: AppColorSchemes.light.onPrimary,
    ),
    cardColor: AppColorSchemes.light.surface,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColorSchemes.light.primary,
        foregroundColor: AppColorSchemes.light.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
    ),

  );

  /// Dark ThemeData
  static final ThemeData darkTheme = ThemeData(
    colorScheme: AppColorSchemes.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColorSchemes.dark.background,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColorSchemes.dark.primary,
      foregroundColor: AppColorSchemes.dark.onPrimary,
    ),
    cardColor: AppColorSchemes.dark.surface,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColorSchemes.dark.primary,
        foregroundColor: AppColorSchemes.dark.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}
