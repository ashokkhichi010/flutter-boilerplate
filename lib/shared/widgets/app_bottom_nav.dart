import 'package:flutter/material.dart';
import 'package:meri_dukan/app/theme/app_spacing.dart';
import 'package:meri_dukan/app/theme/app_theme_extension.dart';
import 'package:meri_dukan/app/theme/app_typography.dart';

enum AppNavTab { home, products, sell, customers, more }

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.active,
    required this.onChanged,
    this.cartCount = 0,
    this.labels,
  });

  final AppNavTab active;
  final ValueChanged<AppNavTab> onChanged;
  final int cartCount;
  final Map<AppNavTab, String>? labels;

  @override
  Widget build(BuildContext context) {
    final ext = context.appTheme;
    final l = labels ?? const {};

    return Container(
      height: ext.bottomNavHeight,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: ext.card,
        border: Border(top: BorderSide(color: ext.border)),
      ),
      child: Row(
        children: AppNavTab.values.map((tab) {
          if (tab == AppNavTab.sell) {
            return Expanded(child: _SellTab(
              label: l[tab] ?? 'Sell',
              active: active == tab,
              cartCount: cartCount,
              onTap: () => onChanged(tab),
            ));
          }
          return Expanded(
            child: _NavItem(
              icon: _iconFor(tab),
              label: l[tab] ?? _defaultLabel(tab),
              active: active == tab,
              onTap: () => onChanged(tab),
            ),
          );
        }).toList(),
      ),
    );
  }

  IconData _iconFor(AppNavTab tab) {
    return switch (tab) {
      AppNavTab.home => Icons.home_outlined,
      AppNavTab.products => Icons.inventory_2_outlined,
      AppNavTab.sell => Icons.shopping_cart_outlined,
      AppNavTab.customers => Icons.people_outline,
      AppNavTab.more => Icons.more_horiz,
    };
  }

  String _defaultLabel(AppNavTab tab) {
    return switch (tab) {
      AppNavTab.home => 'Home',
      AppNavTab.products => 'Products',
      AppNavTab.sell => 'Sell',
      AppNavTab.customers => 'Customers',
      AppNavTab.more => 'More',
    };
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ext = context.appTheme;
    final color = active ? theme.colorScheme.primary : ext.mutedForeground;

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: AppTypography.size10,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _SellTab extends StatelessWidget {
  const _SellTab({
    required this.label,
    required this.active,
    required this.cartCount,
    required this.onTap,
  });

  final String label;
  final bool active;
  final int cartCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ext = context.appTheme;

    return Transform.translate(
      offset: const Offset(0, -8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(
                  alpha: active ? 1 : 0.9,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.35),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    color: theme.colorScheme.onPrimary,
                    size: 20,
                  ),
                  if (cartCount > 0)
                    Positioned(
                      top: -2,
                      right: -2,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          cartCount > 9 ? '9+' : '$cartCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: AppTypography.size10,
              fontWeight: FontWeight.w500,
              color: active ? theme.colorScheme.primary : ext.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }
}
