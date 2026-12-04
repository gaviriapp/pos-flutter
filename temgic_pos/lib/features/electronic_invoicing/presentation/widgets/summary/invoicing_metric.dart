import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Métrica numérica del resumen de facturación electrónica.
class InvoicingMetric extends StatelessWidget {
  /// Crea la métrica.
  const new({required this.value, required this.label, this.valueColor, super.key});

  /// Valor principal.
  final String value;

  /// Etiqueta debajo del valor.
  final String label;

  /// Color opcional del valor.
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: tm.textTheme.headingLG.copyWith(
            fontSize: 28,
            fontWeight: TmFontWeights.bold,
            color: valueColor ?? colors.textPrimary,
          ),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
      ],
    );
  }
}
