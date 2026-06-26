import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:meri_dukan/app/theme/app_colors.dart';
import 'package:meri_dukan/app/theme/app_radius.dart';
import 'package:meri_dukan/app/theme/app_theme_extension.dart';
import 'package:meri_dukan/app/theme/app_typography.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(
        brightness: Brightness.light,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: AppColors.lightPrimary,
          onPrimary: AppColors.lightPrimaryForeground,
          secondary: AppColors.lightSecondary,
          onSecondary: AppColors.lightSecondaryForeground,
          error: AppColors.lightDestructive,
          onError: AppColors.lightDestructiveForeground,
          surface: AppColors.lightCard,
          onSurface: AppColors.lightForeground,
          outline: AppColors.lightBorder,
        ),
        scaffoldBackground: AppColors.lightBackground,
        extension: AppThemeExtension.light,
        textTheme: AppTypography.lightTextTheme,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      );

  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: AppColors.darkPrimary,
          onPrimary: AppColors.darkPrimaryForeground,
          secondary: AppColors.darkSecondary,
          onSecondary: AppColors.darkSecondaryForeground,
          error: AppColors.darkDestructive,
          onError: AppColors.darkDestructiveForeground,
          surface: AppColors.darkCard,
          onSurface: AppColors.darkForeground,
          outline: AppColors.darkBorder,
        ),
        scaffoldBackground: AppColors.darkBackground,
        extension: AppThemeExtension.dark,
        textTheme: AppTypography.darkTextTheme,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      );

  static ThemeData _build({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required AppThemeExtension extension,
    required TextTheme textTheme,
    required SystemUiOverlayStyle systemOverlayStyle,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppTypography.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      extensions: [extension],
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldBackground,
        foregroundColor: colorScheme.onSurface,
        systemOverlayStyle: systemOverlayStyle,
      ),
      cardTheme: CardThemeData(
        color: extension.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.lgAll,
          side: BorderSide(color: extension.border),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: DividerThemeData(
        color: extension.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: extension.inputBackground,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: AppRadius.xlAll,
          borderSide: BorderSide(color: extension.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.xlAll,
          borderSide: BorderSide(color: extension.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.xlAll,
          borderSide: BorderSide(color: extension.ring.withValues(alpha: 0.5)),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: extension.mutedForeground),
        labelStyle: textTheme.titleSmall,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: extension.card,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: extension.card,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        ),
      ),
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.standard,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
