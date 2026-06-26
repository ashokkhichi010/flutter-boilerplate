import 'package:flutter/material.dart';

import 'package:meri_dukan/app/theme/app_colors.dart';

/// Inter-based typography scale.
abstract final class AppTypography {
  static const String fontFamily = 'Inter';

  static const double size10 = 10;
  static const double size11 = 11;
  static const double size12 = 12;
  static const double size13 = 13;
  static const double size15 = 15;
  static const double size16 = 16;
  static const double size18 = 18;

  static TextTheme textTheme({
    required Color foreground,
    required Color mutedForeground,
  }) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: size18,
        fontWeight: FontWeight.w600,
        color: foreground,
        height: 1.5,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: size16,
        fontWeight: FontWeight.w600,
        color: foreground,
        height: 1.5,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: size15,
        fontWeight: FontWeight.w600,
        color: foreground,
        height: 1.5,
      ),
      titleSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: size13,
        fontWeight: FontWeight.w500,
        color: foreground,
        height: 1.5,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: size15,
        fontWeight: FontWeight.w400,
        color: foreground,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: size13,
        fontWeight: FontWeight.w400,
        color: foreground,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: size12,
        fontWeight: FontWeight.w400,
        color: mutedForeground,
        height: 1.5,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: size13,
        fontWeight: FontWeight.w500,
        color: foreground,
        height: 1.5,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: size11,
        fontWeight: FontWeight.w500,
        color: mutedForeground,
        height: 1.5,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: size10,
        fontWeight: FontWeight.w500,
        color: mutedForeground,
        height: 1.5,
      ),
    );
  }

  static TextTheme lightTextTheme = textTheme(
    foreground: AppColors.lightForeground,
    mutedForeground: AppColors.lightMutedForeground,
  );

  static TextTheme darkTextTheme = textTheme(
    foreground: AppColors.darkForeground,
    mutedForeground: AppColors.darkMutedForeground,
  );
}
