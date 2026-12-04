import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/forms/fiscal_configuration/forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/fiscal_configuration/fiscal_configuration_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_card.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_metric.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con la numeración de facturación.
class FiscalNumberingCard extends StatelessWidget {
  /// Crea la card.
  const new({required this.ranges, required this.onSynchronize, super.key});

  /// Rangos disponibles.
  final List<FiscalRangeData> ranges;

  /// Callback para sincronizar los rangos.
  final VoidCallback onSynchronize;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return FiscalCard(
      title: 'Numeración',
      action: TmButton(
        label: 'Sincronizar rangos',
        variant: TmButtonVariant.outlined,
        size: TmButtonSize.small,
        onPressed: onSynchronize,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.sm, TmSpacing.md, TmSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Rango que usa el POS', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
            const SizedBox(height: TmSpacing.xxs),
            ReactiveFormConsumer(
              builder: (context, form, child) {
                final selectedRange = FiscalConfigurationFormController.selectedRange(form, ranges);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 340,
                          child: TmDropdown(
                            formControlName: FiscalConfigurationFormController.rangeControl,
                            hint: 'Selecciona un rango',
                            items: [
                              for (var index = 0; index < ranges.length; index++)
                                TmSelectItem(id: index + 1, name: ranges[index].dropdownLabel),
                            ],
                          ),
                        ),
                        const SizedBox(width: TmSpacing.xs),
                        if (selectedRange != null)
                          TmBadge(
                            label: selectedRange.status.label,
                            variant: selectedRange.status == FiscalRangeStatus.active
                                ? TmBadgeVariant.success
                                : TmBadgeVariant.error,
                            style: TmBadgeStyle.soft,
                          ),
                      ],
                    ),
                    const SizedBox(height: TmSpacing.md),
                    Divider(height: 1, color: colors.divider),
                    const SizedBox(height: TmSpacing.md),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: FiscalMetric(label: 'Prefijo', value: selectedRange?.prefix ?? '—'),
                          ),
                          VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                          Expanded(
                            child: FiscalMetric(label: 'Resolución', value: selectedRange?.resolution ?? '—'),
                          ),
                          VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                          Expanded(
                            child: FiscalMetric(
                              label: 'Vigente hasta',
                              value: selectedRange == null ? '—' : formatInvoicingDate(selectedRange.validUntil),
                            ),
                          ),
                          VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                          Expanded(
                            child: FiscalMetric(
                              label: 'Consecutivos restantes',
                              value: selectedRange == null
                                  ? '—'
                                  : formatInvoicingNumber(selectedRange.remainingConsecutives),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
