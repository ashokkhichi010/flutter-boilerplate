import 'package:flutter/material.dart';
import 'package:meri_dukan/app/theme/app_spacing.dart';
import 'package:meri_dukan/app/theme/app_typography.dart';
import 'package:meri_dukan/core/l10n/generated/app_localizations.dart';

class TypographySection extends StatelessWidget {
  const TypographySection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.sectionTypography, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        Text('Display 18 / w600', style: theme.textTheme.displayLarge),
        const SizedBox(height: AppSpacing.sm),
        Text('Title 15 / w600', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        Text('Body 13', style: theme.textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.sm),
        Text('Label 11', style: theme.textTheme.labelMedium),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Inter weights: 400 / 500 / 600',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: AppTypography.size12,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
