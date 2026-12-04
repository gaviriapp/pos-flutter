import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/paper_width_chip.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tarjeta con encabezado, chip de ancho y vista previa de impresión.
class PrintingPreviewPanel extends StatelessWidget {
  /// Crea el panel.
  const new({required this.title, required this.paperWidthMm, required this.child, super.key});

  /// Título del panel.
  final String title;

  /// Ancho de papel de la impresora seleccionada.
  final int paperWidthMm;

  /// Contenido de la vista previa.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TmSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: tm.textTheme.subheadingSM.copyWith(
                      fontWeight: TmFontWeights.bold,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                PaperWidthChip(paperWidthMm: paperWidthMm),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(TmSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(TmRadius.lg),
                border: Border.all(color: colors.borderSubtle),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final previewWidth = math.min(paperWidthMm * 3.5, constraints.maxWidth);

                  return Center(
                    child: SizedBox(width: previewWidth, child: child),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
