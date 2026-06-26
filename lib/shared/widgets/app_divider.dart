import 'package:flutter/material.dart';
import 'package:meri_dukan/app/theme/app_spacing.dart';
import 'package:meri_dukan/app/theme/app_theme_extension.dart';
import 'package:meri_dukan/app/theme/app_typography.dart';

class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    final ext = context.appTheme;

    if (label == null) {
      return Divider(color: ext.border, height: 1, thickness: 1);
    }

    return Row(
      children: [
        Expanded(child: Divider(color: ext.border, height: 1, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            label!.toUpperCase(),
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: AppTypography.size11,
              fontWeight: FontWeight.w600,
              color: ext.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Expanded(child: Divider(color: ext.border, height: 1, thickness: 1)),
      ],
    );
  }
}
