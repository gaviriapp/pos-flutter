import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card base de las secciones de configuración fiscal.
class FiscalCard extends StatelessWidget {
  /// Crea la card.
  const new({required this.title, required this.child, this.badge, this.action, super.key});

  /// Título de la card.
  final String title;

  /// Contenido de la card.
  final Widget child;

  /// Badge opcional junto al título.
  final Widget? badge;

  /// Acción opcional a la derecha del título.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _FiscalCardHeader(title: title, badge: badge, action: action),
          Divider(height: 1, color: colors.divider),
          child,
        ],
      ),
    );
  }
}

class _FiscalCardHeader extends StatelessWidget {
  const new({required this.title, this.badge, this.action});

  final String title;
  final Widget? badge;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.md, TmSpacing.md, TmSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: tm.textTheme.subheadingSM.copyWith(
                      fontWeight: TmFontWeights.bold,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                if (badge != null) ...[const SizedBox(width: TmSpacing.xs), badge!],
              ],
            ),
          ),
          if (action != null) ...[const SizedBox(width: TmSpacing.md), action!],
        ],
      ),
    );
  }
}
