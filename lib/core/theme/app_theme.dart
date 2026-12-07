import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.accentGreen,
      onPrimary: AppColors.deepForestBottom,
      secondary: AppColors.botanicalLeaf,
      onSecondary: AppColors.textPrimary,
      tertiary: AppColors.foliageHighlight,
      error: AppColors.dangerRed,
      onError: AppColors.deepForestBottom,
      surface: AppColors.mossyRockMid,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.glassBorder,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.transparent,
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        indicatorColor: AppColors.glassActive,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.accentGreen
              : Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(AppColors.deepForestBottom),
        side: const BorderSide(color: AppColors.textMuted, width: 1.5),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.mossyRockMid,
        contentTextStyle: TextStyle(color: AppColors.textPrimary),
        actionTextColor: AppColors.accentGreen,
        behavior: SnackBarBehavior.floating,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: AppColors.textMuted),
        border: InputBorder.none,
      ),
    );
  }
}
