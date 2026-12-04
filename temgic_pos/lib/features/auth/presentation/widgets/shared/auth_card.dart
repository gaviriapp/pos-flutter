import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card de dos columnas compartida por login y registro.
class AuthCard extends StatelessWidget {
  /// Crea la card.
  const new({required this.illustration, required this.child, this.leftFlex = 5, this.rightFlex = 7, super.key});

  /// Ilustración de la columna izquierda.
  final Widget illustration;

  /// Contenido de la columna derecha.
  final Widget child;

  /// Proporción de la columna izquierda.
  final int leftFlex;

  /// Proporción de la columna derecha.
  final int rightFlex;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(TmRadius.lg),
        boxShadow: tm.shadows.md,
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: leftFlex, child: illustration),
            VerticalDivider(width: 1, thickness: 1, color: colors.primary.withValues(alpha: 0.18)),
            Expanded(flex: rightFlex, child: child),
          ],
        ),
      ),
    );
  }
}
