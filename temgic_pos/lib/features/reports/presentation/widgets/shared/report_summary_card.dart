import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card compacto de resumen usado en los reportes.
class ReportSummaryCard extends StatelessWidget {
  /// Crea el card.
  const new({required this.label, required this.value, this.valueColor, super.key});

  /// Etiqueta del resumen.
  final String label;

  /// Valor del resumen.
  final String value;

  /// Color opcional del valor.
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          const SizedBox(width: TmSpacing.md),
          Text(
            value,
            style: tm.textTheme.bodySemiBold.copyWith(
              fontWeight: TmFontWeights.bold,
              color: valueColor ?? colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
