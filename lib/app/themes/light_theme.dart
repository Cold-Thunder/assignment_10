import 'package:assignment/app/themes/app_text_theme.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';

class LightTheme {
  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.card,
      textTheme: AppTextTheme.textTheme(AppColors.textPrimary),
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      appBarTheme: const AppBarTheme(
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