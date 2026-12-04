import 'package:flutter/material.dart';
import 'package:temgic_pos/features/tables/presentation/models/table_config_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla del listado de mesas.
class TablesConfigTable extends StatelessWidget {
  /// Crea la tabla.
  const new({required this.tables, required this.onDelete, super.key});

  /// Mesas visibles.
  final List<TableConfigData> tables;

  /// Callback para eliminar una mesa.
  final ValueChanged<TableConfigData> onDelete;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return TmTable(
      columns: const [
        TmTableColumn(label: 'Mesa', flex: 3),
        TmTableColumn(label: 'Estado', flex: 2, alignment: Alignment.center),
        TmTableColumn(label: '', flex: 2, alignment: Alignment.centerRight),
      ],
      rows: [
        for (final table in tables)
          TmTableRow(
            cells: [
              Text(table.name, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
              TmBadge(
                label: table.isActive ? 'Activa' : 'Inactiva',
                variant: table.isActive ? TmBadgeVariant.success : TmBadgeVariant.neutral,
                style: TmBadgeStyle.soft,
              ),
              TmButton(
                label: 'Eliminar',
                size: TmButtonSize.small,
                borderRadius: TmRadius.full,
                onPressed: () => onDelete(table),
              ),
            ],
          ),
      ],
    );
  }
}
