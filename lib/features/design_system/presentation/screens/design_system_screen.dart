import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meri_dukan/app/theme/app_spacing.dart';
import 'package:meri_dukan/core/l10n/generated/app_localizations.dart';
import 'package:meri_dukan/features/bootstrap/presentation/widgets/bootstrap_status_strip.dart';
import 'package:meri_dukan/features/design_system/presentation/widgets/buttons_section.dart';
import 'package:meri_dukan/features/design_system/presentation/widgets/cards_section.dart';
import 'package:meri_dukan/features/design_system/presentation/widgets/colors_section.dart';
import 'package:meri_dukan/features/design_system/presentation/widgets/inputs_section.dart';
import 'package:meri_dukan/features/design_system/presentation/widgets/overlays_section.dart';
import 'package:meri_dukan/features/design_system/presentation/widgets/typography_section.dart';
import 'package:meri_dukan/shared/widgets/app_bottom_nav.dart';
import 'package:meri_dukan/shared/widgets/app_scaffold.dart';

class DesignSystemScreen extends ConsumerStatefulWidget {
  const DesignSystemScreen({super.key});

  @override
  ConsumerState<DesignSystemScreen> createState() => _DesignSystemScreenState();
}

class _DesignSystemScreenState extends ConsumerState<DesignSystemScreen> {
  AppNavTab _activeTab = AppNavTab.home;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.designSystemTitle,
      bottomNav: AppBottomNav(
        active: _activeTab,
        onChanged: (tab) => setState(() => _activeTab = tab),
        cartCount: 3,
        labels: {
          AppNavTab.home: l10n.navHome,
          AppNavTab.products: l10n.navProducts,
          AppNavTab.sell: l10n.navSell,
          AppNavTab.customers: l10n.navCustomers,
          AppNavTab.more: l10n.navMore,
        },
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: const [
          BootstrapStatusStrip(),
          SizedBox(height: AppSpacing.xxl),
          ColorsSection(),
          SizedBox(height: AppSpacing.xxl),
          TypographySection(),
          SizedBox(height: AppSpacing.xxl),
          ButtonsSection(),
          SizedBox(height: AppSpacing.xxl),
          InputsSection(),
          SizedBox(height: AppSpacing.xxl),
          CardsSection(),
          SizedBox(height: AppSpacing.xxl),
          OverlaysSection(),
          SizedBox(height: AppSpacing.xxl),
          MiscSection(),
          SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }
}
