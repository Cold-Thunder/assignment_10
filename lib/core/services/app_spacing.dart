import 'package:flutter/material.dart';

class AppSpacing {
  const AppSpacing._();
  static const double radius = 10;

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

extension AppSpacingExtension on BuildContext {
  AppSpacingValues get spacing => const AppSpacingValues();
}

class AppSpacingValues {
  const AppSpacingValues();

  double get radius => AppSpacing.radius;
  double get xs => AppSpacing.xs;
  double get sm => AppSpacing.sm;
  double get md => AppSpacing.md;
  double get lg => AppSpacing.lg;
  double get xl => AppSpacing.xl;
  double get xxl => AppSpacing.xxl;
}