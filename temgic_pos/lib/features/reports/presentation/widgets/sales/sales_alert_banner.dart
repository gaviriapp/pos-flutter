import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Aviso compacto de documentos pendientes o con error del período.
class SalesAlertBanner extends StatelessWidget {
  /// Crea el aviso.
  const new({
    required this.pendingDocuments,
    required this.errorDocuments,
    required this.onReview,
    super.key,
  });

  /// Cantidad de documentos pendientes.
  final int pendingDocuments;

  /// Cantidad de documentos con error.
  final int errorDocuments;

  /// Callback para revisar los documentos.
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      height: TmSizes.controlMd,
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      decoration: BoxDecoration(
        color: colors.warningSubtle,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: colors.warning.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: colors.warning, size: TmSizes.iconMd),
          const SizedBox(width: TmSpacing.xs),
          Text(
            'Documentos del período',
            style: tm.textTheme.label.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(width: TmSpacing.xs),
          Text(
            '$pendingDocuments pendientes · $errorDocuments con error',
            style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(width: TmSpacing.sm),
          TmButton(
            label: 'Revisar',
            variant: TmButtonVariant.ghost,
            size: TmButtonSize.small,
            onPressed: onReview,
          ),
        ],
      ),
    );
  }
}
