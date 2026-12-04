import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtro de período del reporte de ventas.
class SalesPeriodFilter extends StatelessWidget {
  /// Crea el filtro.
  const new({
    required this.period,
    required this.dateRange,
    required this.onPeriodChanged,
    required this.onDateRangeChanged,
    super.key,
  });

  /// Período seleccionado.
  final SalesPeriodPreset period;

  /// Rango de fechas visible.
  final DateTimeRange dateRange;

  /// Callback al cambiar el preset.
  final ValueChanged<SalesPeriodPreset> onPeriodChanged;

  /// Callback al cambiar el rango.
  final ValueChanged<DateTimeRange?> onDateRangeChanged;

  @override
  Widget build(BuildContext context) {
    return ContentPanel(
      child: Row(
        children: [
          Expanded(
            child: TmSegmentedControl(
              items: [for (final preset in SalesPeriodPreset.values) TmSelectItem(id: preset.id, name: preset.label)],
              value: period.id,
              onChanged: (id) => onPeriodChanged(SalesPeriodPreset.fromId(id)),
              expanded: true,
              size: TmButtonSize.large,
            ),
          ),
          const SizedBox(width: TmSpacing.lg),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: TmDateRangePicker(value: dateRange, onChanged: onDateRangeChanged, hint: 'Selecciona un rango'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
