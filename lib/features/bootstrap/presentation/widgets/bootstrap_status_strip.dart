import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meri_dukan/app/providers/core_providers.dart';
import 'package:meri_dukan/app/theme/app_spacing.dart';
import 'package:meri_dukan/core/l10n/generated/app_localizations.dart';
import 'package:meri_dukan/shared/widgets/app_card.dart';

class BootstrapStatusStrip extends ConsumerWidget {
  const BootstrapStatusStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final config = ref.watch(appConfigProvider);
    final schemaVersion = ref.watch(schemaVersionProvider);
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.bootstrapReady,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              _Row(
                icon: Icons.settings_outlined,
                label: l10n.environmentLabel,
                value: config.environment.label,
              ),
              const SizedBox(height: AppSpacing.sm),
              schemaVersion.when(
                data: (version) => _Row(
                  icon: Icons.storage_outlined,
                  label: l10n.databaseReady,
                  value: version == null
                      ? '—'
                      : '${l10n.schemaVersionLabel}: $version',
                ),
                loading: () => _Row(
                  icon: Icons.storage_outlined,
                  label: l10n.databaseReady,
                  value: '...',
                ),
                error: (error, _) => _Row(
                  icon: Icons.error_outline,
                  label: l10n.databaseReady,
                  value: error.toString(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.labelLarge),
              Text(value, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
