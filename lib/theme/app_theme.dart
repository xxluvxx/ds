import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color canvas = Color(0xFFF6F7F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF1F3F6);
  static const Color border = Color(0xFFE7EAEF);

  static const Color textPrimary = Color(0xFF142129);
  static const Color textSecondary = Color(0xFF53616A);
  static const Color textMuted = Color(0xFF7B8790);

  static const Color orangeStart = Color(0xFFFF9633);
  static const Color orangeEnd = Color(0xFFFF7A14);
  static const Color orangeDark = Color(0xFFED650A);
  static const Color orangeSoft = Color(0xFFFFF4E8);

  static const Color positive = Color(0xFF1FA67A);
  static const Color positiveSoft = Color(0xFFE6F6F0);

  static const Color negative = Color(0xFFE05252);
  static const Color negativeSoft = Color(0xFFFCECEC);
}

class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
}

class AppRadii {
  const AppRadii._();

  static const double control = 12;
  static const double card = 20;
  static const double iconBox = 10;
}

class AppText {
  const AppText._();

  static const List<FontFeature> tabular = [FontFeature.tabularFigures()];

  static const TextStyle profileName = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  static const TextStyle screenTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle summaryLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
  );

  static const TextStyle summaryValue = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.positive,
    fontFeatures: tabular,
    height: 1.2,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    fontFeatures: tabular,
  );

  static const TextStyle bodyMuted = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    fontFeatures: tabular,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    fontFeatures: tabular,
  );
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.canvas,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.orangeEnd,
      brightness: Brightness.light,
      surface: AppColors.surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.canvas,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: AppText.screenTitle,
      centerTitle: true,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.textPrimary,
      contentTextStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.surface,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.control),
      ),
    ),
  );
}
