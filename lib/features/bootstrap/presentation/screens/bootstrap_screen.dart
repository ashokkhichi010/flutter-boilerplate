import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meri_dukan/app/providers/core_providers.dart';
import 'package:meri_dukan/core/l10n/generated/app_localizations.dart';

class BootstrapScreen extends ConsumerWidget {
  const BootstrapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final config = ref.watch(appConfigProvider);
    final schemaVersion = ref.watch(schemaVersionProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icons/app_logo.png',
                width: 96,
                height: 96,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.storefront_rounded,
                  size: 96,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.appTitle,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.bootstrapReady,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 32),
              _StatusCard(
                icon: Icons.settings_outlined,
                label: l10n.environmentLabel,
                value: config.environment.label,
              ),
              const SizedBox(height: 12),
              schemaVersion.when(
                data: (version) => _StatusCard(
                  icon: Icons.storage_outlined,
                  label: l10n.databaseReady,
                  value: version == null
                      ? '—'
                      : '${l10n.schemaVersionLabel}: $version',
                ),
                loading: () => const _StatusCard(
                  icon: Icons.storage_outlined,
                  label: 'Database',
                  value: 'Loading...',
                ),
                error: (error, _) => _StatusCard(
                  icon: Icons.error_outline,
                  label: l10n.databaseReady,
                  value: error.toString(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }
}
