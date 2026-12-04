import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Chip con el ancho de papel de una impresora.
class PaperWidthChip extends StatelessWidget {
  /// Crea el chip.
  const new({required this.paperWidthMm, super.key});

  /// Ancho de papel en milímetros.
  final int? paperWidthMm;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(TmRadius.sm)),
      child: Text(
        paperWidthMm == null ? '—' : '$paperWidthMm mm',
        style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary),
      ),
    );
  }
}
