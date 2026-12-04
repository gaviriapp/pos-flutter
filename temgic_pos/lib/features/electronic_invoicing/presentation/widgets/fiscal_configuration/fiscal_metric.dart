import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Métrica de label y valor usada en configuración fiscal.
class FiscalMetric extends StatelessWidget {
  /// Crea la métrica.
  const new({required this.label, required this.value, super.key});

  /// Etiqueta de la métrica.
  final String label;

  /// Valor de la métrica.
  final String value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        const SizedBox(height: TmSpacing.xxs),
        Text(value, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
      ],
    );
  }
}
