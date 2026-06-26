import 'package:flutter/material.dart';
import 'package:meri_dukan/app/theme/app_theme_extension.dart';
import 'package:meri_dukan/shared/widgets/app_bottom_nav.dart';
import 'package:meri_dukan/shared/widgets/app_header.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.onBack,
    this.actions,
    this.bottomNav,
    this.floatingActionButton,
    this.showHeader = true,
  });

  final Widget body;
  final String? title;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final AppBottomNav? bottomNav;
  final Widget? floatingActionButton;
  final bool showHeader;

  @override
  Widget build(BuildContext context) {
    final ext = context.appTheme;
    final bottomPadding = bottomNav != null ? ext.bottomNavHeight : 0.0;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showHeader && title != null)
              AppHeader(title: title!, onBack: onBack, actions: actions),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomPadding),
                child: body,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottomNav,
    );
  }
}
