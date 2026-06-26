import 'package:flutter/material.dart';

/// Extra semantic tokens not covered by [ColorScheme].
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.card,
    required this.cardForeground,
    required this.muted,
    required this.mutedForeground,
    required this.accent,
    required this.accentForeground,
    required this.inputBackground,
    required this.border,
    required this.ring,
    required this.chart1,
    required this.chart2,
    required this.chart3,
    required this.chart4,
    required this.chart5,
    required this.bottomNavHeight,
  });

  final Color card;
  final Color cardForeground;
  final Color muted;
  final Color mutedForeground;
  final Color accent;
  final Color accentForeground;
  final Color inputBackground;
  final Color border;
  final Color ring;
  final Color chart1;
  final Color chart2;
  final Color chart3;
  final Color chart4;
  final Color chart5;
  final double bottomNavHeight;

  static AppThemeExtension light = const AppThemeExtension(
    card: Color(0xFFFFFFFF),
    cardForeground: Color(0xFF111A11),
    muted: Color(0xFFEDF2ED),
    mutedForeground: Color(0xFF5A6B5A),
    accent: Color(0xFFFEF9C3),
    accentForeground: Color(0xFF713F12),
    inputBackground: Color(0xFFEDF2ED),
    border: Color(0x17000000),
    ring: Color(0xFF16A34A),
    chart1: Color(0xFF16A34A),
    chart2: Color(0xFF0EA5E9),
    chart3: Color(0xFFF59E0B),
    chart4: Color(0xFF8B5CF6),
    chart5: Color(0xFFEF4444),
    bottomNavHeight: 64,
  );

  static AppThemeExtension dark = const AppThemeExtension(
    card: Color(0xFF172117),
    cardForeground: Color(0xFFE8F5E9),
    muted: Color(0xFF1F3325),
    mutedForeground: Color(0xFF7DAA80),
    accent: Color(0xFF1A3320),
    accentForeground: Color(0xFF86EFAC),
    inputBackground: Color(0xFF1F3325),
    border: Color(0x14FFFFFF),
    ring: Color(0xFF4ADE80),
    chart1: Color(0xFF4ADE80),
    chart2: Color(0xFF38BDF8),
    chart3: Color(0xFFFBBF24),
    chart4: Color(0xFFA78BFA),
    chart5: Color(0xFFF87171),
    bottomNavHeight: 64,
  );

  @override
  AppThemeExtension copyWith({
    Color? card,
    Color? cardForeground,
    Color? muted,
    Color? mutedForeground,
    Color? accent,
    Color? accentForeground,
    Color? inputBackground,
    Color? border,
    Color? ring,
    Color? chart1,
    Color? chart2,
    Color? chart3,
    Color? chart4,
    Color? chart5,
    double? bottomNavHeight,
  }) {
    return AppThemeExtension(
      card: card ?? this.card,
      cardForeground: cardForeground ?? this.cardForeground,
      muted: muted ?? this.muted,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      accent: accent ?? this.accent,
      accentForeground: accentForeground ?? this.accentForeground,
      inputBackground: inputBackground ?? this.inputBackground,
      border: border ?? this.border,
      ring: ring ?? this.ring,
      chart1: chart1 ?? this.chart1,
      chart2: chart2 ?? this.chart2,
      chart3: chart3 ?? this.chart3,
      chart4: chart4 ?? this.chart4,
      chart5: chart5 ?? this.chart5,
      bottomNavHeight: bottomNavHeight ?? this.bottomNavHeight,
    );
  }

  @override
  AppThemeExtension lerp(AppThemeExtension? other, double t) {
    if (other == null) return this;
    return AppThemeExtension(
      card: Color.lerp(card, other.card, t)!,
      cardForeground: Color.lerp(cardForeground, other.cardForeground, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentForeground: Color.lerp(accentForeground, other.accentForeground, t)!,
      inputBackground: Color.lerp(inputBackground, other.inputBackground, t)!,
      border: Color.lerp(border, other.border, t)!,
      ring: Color.lerp(ring, other.ring, t)!,
      chart1: Color.lerp(chart1, other.chart1, t)!,
      chart2: Color.lerp(chart2, other.chart2, t)!,
      chart3: Color.lerp(chart3, other.chart3, t)!,
      chart4: Color.lerp(chart4, other.chart4, t)!,
      chart5: Color.lerp(chart5, other.chart5, t)!,
      bottomNavHeight: bottomNavHeight,
    );
  }
}

extension AppThemeExtensionContext on BuildContext {
  AppThemeExtension get appTheme => Theme.of(this).extension<AppThemeExtension>()!;
}
