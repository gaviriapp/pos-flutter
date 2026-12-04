import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/summary/invoicing_metric.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con la numeración y el cupo de facturación.
class InvoicingNumberingCard extends StatelessWidget {
  /// Crea el card.
  const new({
    required this.prefix,
    required this.rangeValidUntil,
    required this.remainingConsecutives,
    required this.planName,
    required this.planValidUntil,
    required this.availableDocuments,
    required this.onReviewNumbering,
    super.key,
  });

  /// Prefijo del rango de facturación.
  final String prefix;

  /// Vigencia del rango de facturación.
  final DateTime rangeValidUntil;

  /// Consecutivos restantes.
  final int remainingConsecutives;

  /// Nombre del plan.
  final String planName;

  /// Vigencia del plan.
  final DateTime planValidUntil;

  /// Documentos disponibles en el plan.
  final int availableDocuments;

  /// Callback para revisar la numeración.
  final VoidCallback onReviewNumbering;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.md, TmSpacing.md, TmSpacing.sm),
            child: Text(
              'Numeración y cupo',
              style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
          ),
          Divider(height: 1, color: colors.divider),
          Padding(
            padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.sm, TmSpacing.md, TmSpacing.md),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Rango de facturación',
                          style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                        ),
                        const SizedBox(height: TmSpacing.xxs),
                        Text(
                          'Prefijo $prefix · Vigente hasta el ${formatInvoicingDate(rangeValidUntil)}',
                          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                        ),
                        const SizedBox(height: TmSpacing.sm),
                        InvoicingMetric(
                          value: formatInvoicingNumber(remainingConsecutives),
                          label: 'Consecutivos restantes',
                        ),
                        const SizedBox(height: TmSpacing.xs),
                        TmButton(
                          label: 'Revisar numeración',
                          variant: TmButtonVariant.ghost,
                          size: TmButtonSize.small,
                          onPressed: onReviewNumbering,
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(planName, style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
                        const SizedBox(height: TmSpacing.xxs),
                        Text(
                          'Vigente hasta el ${formatInvoicingDate(planValidUntil)}',
                          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                        ),
                        const SizedBox(height: TmSpacing.sm),
                        InvoicingMetric(
                          value: formatInvoicingNumber(availableDocuments),
                          label: 'Documentos disponibles',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
