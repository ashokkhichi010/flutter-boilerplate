import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_app/app/providers/theme_provider.dart';
import 'package:my_app/app/theme/app_spacing.dart';
import 'package:my_app/core/l10n/generated/app_localizations.dart';
import 'package:my_app/shared/widgets/app_bottom_sheet.dart';
import 'package:my_app/shared/widgets/app_button.dart';
import 'package:my_app/shared/widgets/app_dialog.dart';
import 'package:my_app/shared/widgets/app_divider.dart';
import 'package:my_app/shared/widgets/app_segmented_control.dart';

class OverlaysSection extends ConsumerWidget {
  const OverlaysSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.sectionOverlays,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            AppButton(
              label: l10n.showDialog,
              onPressed: () => AppDialog.showConfirm(
                context: context,
                title: l10n.demoDialogTitle,
                message: l10n.demoDialogMessage,
                confirmLabel: l10n.confirm,
                cancelLabel: l10n.cancel,
              ),
            ),
            AppButton(
              label: l10n.showSheet,
              variant: AppButtonVariant.secondary,
              onPressed: () => AppBottomSheet.show(
                context: context,
                title: l10n.demoSheetTitle,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Text(l10n.demoSheetBody),
                ),
              ),
            ),
            AppButton(
              label: l10n.toggleTheme,
              variant: AppButtonVariant.ghost,
              onPressed: () {
                final current = ref.read(themeModeProvider);
                ref
                    .read(themeModeProvider.notifier)
                    .state = current == ThemeMode.dark
                    ? ThemeMode.light
                    : ThemeMode.dark;
              },
            ),
          ],
        ),
      ],
    );
  }
}

class MiscSection extends StatefulWidget {
  const MiscSection({super.key});

  @override
  State<MiscSection> createState() => _MiscSectionState();
}

class _MiscSectionState extends State<MiscSection> {
  String _segment = 'a';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.sectionMisc, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        AppSegmentedControl<String>(
          value: _segment,
          onChanged: (v) => setState(() => _segment = v),
          options: const [
            AppSegmentedOption(value: 'a', label: 'Option A'),
            AppSegmentedOption(value: 'b', label: 'Option B'),
            AppSegmentedOption(value: 'c', label: 'Option C'),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        const AppDivider(),
        const SizedBox(height: AppSpacing.md),
        const AppDivider(label: 'Section'),
      ],
    );
  }
}
