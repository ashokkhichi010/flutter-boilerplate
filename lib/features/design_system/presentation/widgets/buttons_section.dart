import 'package:flutter/material.dart';
import 'package:my_app/app/theme/app_spacing.dart';
import 'package:my_app/core/l10n/generated/app_localizations.dart';
import 'package:my_app/shared/widgets/app_button.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.sectionButtons,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            AppButton(label: l10n.primary, onPressed: () {}),
            AppButton(
              label: l10n.secondary,
              variant: AppButtonVariant.secondary,
              onPressed: () {},
            ),
            AppButton(
              label: l10n.ghost,
              variant: AppButtonVariant.ghost,
              onPressed: () {},
            ),
            AppButton(
              label: l10n.danger,
              variant: AppButtonVariant.danger,
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(label: l10n.primary, fullWidth: true, onPressed: () {}),
      ],
    );
  }
}
