import 'package:assignment/app/themes/app_colors.dart';
import 'package:assignment/app/themes/app_text_theme.dart';
import 'package:flutter/material.dart';

import 'app_dark_colors.dart';

class DarkTheme {
  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: AppDarkColors.background,
      cardColor: AppDarkColors.card,
      textTheme: AppTextTheme.textTheme(AppDarkColors.textPrimary),
      colorScheme:  ColorScheme.dark(
        primary: AppDarkColors.primary,
        secondary: AppDarkColors.secondary,
        surface: AppDarkColors.surface,
        error: AppDarkColors.error,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        leadingWidth: 50,
        iconTheme: IconThemeData(
          color: AppColors.background
        ),
        titleSpacing: 0,
        backgroundColor: AppColors.transparent,
        titleTextStyle: TextStyle(
            color: AppColors.card,
            fontSize: 16,
            fontWeight: FontWeight.bold
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}