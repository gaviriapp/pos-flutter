import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Layout interno compartido por los estados (empty/error) de TEMGIC UI.
class TmStateView extends StatelessWidget {
  const TmStateView({
    super.key,
    this.icon,
    required this.title,
    this.description,
    this.action,
    this.padding = const EdgeInsets.all(TmSpacing.lg),
    this.iconBackgroundColor,
    this.iconColor,
  });

  final IconData? icon;
  final String title;
  final String? description;
  final Widget? action;
  final EdgeInsetsGeometry padding;
  final Color? iconBackgroundColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: iconBackgroundColor ?? colors.primarySubtle, shape: BoxShape.circle),
              child: Icon(icon, size: 32, color: iconColor ?? colors.primary),
            ),
            const SizedBox(height: TmSpacing.md),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
            style: tm.textTheme.subheadingSM.copyWith(color: colors.textPrimary),
          ),
          if (description != null) ...[
            const SizedBox(height: TmSpacing.xs),
            Text(
              description!,
              textAlign: TextAlign.center,
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
          ],
          if (action != null) ...[const SizedBox(height: TmSpacing.lg), action!],
        ],
      ),
    );
  }
}
