import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel blanco con borde usado por las pantallas de configuración.
class ContentPanel extends StatelessWidget {
  /// Crea el [ContentPanel].
  const new({required this.child, this.padding = const EdgeInsets.all(TmSpacing.md), super.key});

  /// Contenido del panel.
  final Widget child;

  /// Padding interno.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(TmRadius.lg),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
