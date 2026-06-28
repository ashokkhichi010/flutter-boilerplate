import 'package:flutter/material.dart';
import 'package:my_app/app/theme/app_radius.dart';
import 'package:my_app/app/theme/app_spacing.dart';
import 'package:my_app/app/theme/app_theme_extension.dart';
import 'package:my_app/app/theme/app_typography.dart';

enum AppButtonVariant { primary, secondary, ghost, danger }

enum AppButtonSize { sm, md, lg }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.fullWidth = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool fullWidth;
  final Widget? icon;

  bool get _disabled => onPressed == null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ext = context.appTheme;
    final colors = _resolveColors(theme, ext);

    final padding = switch (size) {
      AppButtonSize.sm => const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      AppButtonSize.md => const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      AppButtonSize.lg => const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 14,
      ),
    };

    final fontSize = switch (size) {
      AppButtonSize.sm => AppTypography.size13,
      AppButtonSize.md => AppTypography.size13,
      AppButtonSize.lg => AppTypography.size15,
    };

    final child = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[icon!, const SizedBox(width: AppSpacing.sm)],
        Text(
          label,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
            color: colors.foreground,
          ),
        ),
      ],
    );

    return Material(
      color: colors.background,
      borderRadius: AppRadius.xlAll,
      child: InkWell(
        onTap: _disabled ? null : onPressed,
        borderRadius: AppRadius.xlAll,
        child: Container(
          width: fullWidth ? double.infinity : null,
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: AppRadius.xlAll,
            border: colors.border != null
                ? Border.all(color: colors.border!)
                : null,
          ),
          child: Opacity(opacity: _disabled ? 0.5 : 1, child: child),
        ),
      ),
    );
  }

  _ButtonColors _resolveColors(ThemeData theme, AppThemeExtension ext) {
    switch (variant) {
      case AppButtonVariant.primary:
        return _ButtonColors(
          background: theme.colorScheme.primary,
          foreground: theme.colorScheme.onPrimary,
        );
      case AppButtonVariant.secondary:
        return _ButtonColors(
          background: ext.card,
          foreground: theme.colorScheme.onSurface,
          border: ext.border,
        );
      case AppButtonVariant.ghost:
        return _ButtonColors(
          background: Colors.transparent,
          foreground: theme.colorScheme.onSurface,
        );
      case AppButtonVariant.danger:
        return _ButtonColors(
          background: theme.colorScheme.error,
          foreground: theme.colorScheme.onError,
        );
    }
  }
}

class _ButtonColors {
  const _ButtonColors({
    required this.background,
    required this.foreground,
    this.border,
  });

  final Color background;
  final Color foreground;
  final Color? border;
}
