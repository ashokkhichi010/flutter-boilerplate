import 'package:flutter/material.dart';
import 'package:my_app/app/theme/app_spacing.dart';
import 'package:my_app/core/l10n/generated/app_localizations.dart';
import 'package:my_app/shared/widgets/app_card.dart';
import 'package:my_app/shared/widgets/app_empty_state.dart';

class CardsSection extends StatelessWidget {
  const CardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.sectionCards, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sample card', style: theme.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Card with border and 12px radius.',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.huge),
        AppEmptyState(
          icon: Icons.inventory_2_outlined,
          title: l10n.demoEmptyTitle,
          description: l10n.demoEmptyDescription,
          action: Text(l10n.demoAddItem, style: theme.textTheme.labelLarge),
        ),
      ],
    );
  }
}
