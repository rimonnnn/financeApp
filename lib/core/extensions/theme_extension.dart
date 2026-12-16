import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:flutter/material.dart';

extension ThemeX on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get textColor => Theme.of(this).colorScheme.onSurface;

  Color get borderColor =>
      isDark ? AppColors.darkBorder : AppColors.borderColor;

  Color get surfaceColor =>
      isDark ? AppColors.darkSurface : AppColors.whiteColor;
}