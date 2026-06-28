import 'package:flutter/material.dart';
import 'package:my_app/app/theme/app_spacing.dart';
import 'package:my_app/app/theme/app_theme_extension.dart';
import 'package:my_app/core/l10n/generated/app_localizations.dart';

class ColorsSection extends StatelessWidget {
  const ColorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ext = context.appTheme;
    final theme = Theme.of(context);

    final swatches = [
      ('Primary', theme.colorScheme.primary),
      ('Background', theme.scaffoldBackgroundColor),
      ('Card', ext.card),
      ('Muted', ext.muted),
      ('Accent', ext.accent),
      ('Destructive', theme.colorScheme.error),
      ('Chart 1', ext.chart1),
      ('Chart 2', ext.chart2),
    ];

    return _Section(
      title: l10n.sectionColors,
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: swatches
            .map((s) => _Swatch(label: s.$1, color: s.$2))
            .toList(),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: context.appTheme.border),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}
