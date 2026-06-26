import 'package:flutter/material.dart';
import 'package:meri_dukan/app/theme/app_spacing.dart';
import 'package:meri_dukan/core/l10n/generated/app_localizations.dart';
import 'package:meri_dukan/shared/widgets/app_search_bar.dart';
import 'package:meri_dukan/shared/widgets/app_text_field.dart';

class InputsSection extends StatelessWidget {
  const InputsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.sectionInputs, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          label: l10n.sampleLabel,
          hint: l10n.sampleHint,
          required: true,
          helperText: l10n.sampleHelper,
        ),
        const SizedBox(height: AppSpacing.md),
        AppSearchBar(hint: l10n.searchHint),
      ],
    );
  }
}
