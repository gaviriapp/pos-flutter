import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';

/// Columna de [TmTable].
///
/// [flex] distribuye el ancho disponible y [alignment] alinea el contenido de
/// cada celda dentro de la columna.
class TmTableColumn {
  /// Crea el [TmTableColumn].
  const TmTableColumn({required this.label, this.flex = 1, this.alignment = Alignment.centerLeft});

  /// Texto del encabezado.
  final String label;

  /// Proporción del ancho total que ocupa la columna.
  final int flex;

  /// Alineación del contenido de la columna.
  final Alignment alignment;
}

/// Fila de [TmTable].
class TmTableRow {
  /// Crea el [TmTableRow].
  const TmTableRow({required this.cells});

  /// Celdas de la fila (deben coincidir con las columnas de la tabla).
  final List<Widget> cells;
}

/// Tabla simple de TEMGIC UI.
///
/// Renderiza un encabezado y filas con columnas proporcionales. No incluye
/// ordenamiento ni paginación: es una tabla de presentación. Para conjuntos de
/// datos grandes con interacción avanzada, evaluar un data grid dedicado.
///
/// ## Ejemplo:
/// ```dart
/// TmTable(
///   columns: [
///     TmTableColumn(label: 'Hora'),
///     TmTableColumn(label: 'Motivo', flex: 3),
///     TmTableColumn(label: 'Valor', alignment: Alignment.centerRight),
///   ],
///   rows: [
///     TmTableRow(cells: [Text('08:35'), Text('Compra de hielo'), Text('-30.000')]),
///   ],
/// )
/// ```
class TmTable extends StatelessWidget {
  /// Crea el [TmTable].
  const TmTable({
    required this.columns,
    required this.rows,
    this.striped = false,
    this.onRowTap,
    this.selectedRowIndex,
    this.selectedRowColor,
    this.selectedRowBorderColor,
    super.key,
  });

  /// Columnas de la tabla.
  final List<TmTableColumn> columns;

  /// Filas de la tabla.
  final List<TmTableRow> rows;

  /// Si alterna el fondo de las filas.
  final bool striped;

  /// Callback al tocar una fila. Recibe el índice de la fila.
  final ValueChanged<int>? onRowTap;

  /// Índice de la fila seleccionada.
  final int? selectedRowIndex;

  /// Color de fondo de la fila seleccionada.
  ///
  /// Si es `null`, se usa `colors.primarySubtle`.
  final Color? selectedRowColor;

  /// Color del borde izquierdo de la fila seleccionada.
  ///
  /// Si es `null`, no se dibuja el borde.
  final Color? selectedRowBorderColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final headerStyle = tm.textTheme.label.copyWith(color: colors.textSecondary);

    assert(
      rows.every((row) => row.cells.length == columns.length),
      'Cada fila debe tener la misma cantidad de celdas que de columnas.',
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
            color: colors.surfaceVariant,
            child: _TmTableRowLayout(
              columns: columns,
              cells: [for (final column in columns) Text(column.label, style: headerStyle)],
            ),
          ),
          for (var index = 0; index < rows.length; index++)
            _TmTableRow(
              columns: columns,
              row: rows[index],
              index: index,
              isLast: index == rows.length - 1,
              striped: striped,
              selected: selectedRowIndex == index,
              selectedRowColor: selectedRowColor,
              selectedRowBorderColor: selectedRowBorderColor,
              onTap: onRowTap == null ? null : () => onRowTap!(index),
            ),
        ],
      ),
    );
  }
}

/// Fila de la tabla con selección y tap opcionales.
class _TmTableRow extends StatelessWidget {
  const _TmTableRow({
    required this.columns,
    required this.row,
    required this.index,
    required this.isLast,
    required this.striped,
    required this.selected,
    required this.selectedRowColor,
    required this.selectedRowBorderColor,
    required this.onTap,
  });

  final List<TmTableColumn> columns;
  final TmTableRow row;
  final int index;
  final bool isLast;
  final bool striped;
  final bool selected;
  final Color? selectedRowColor;
  final Color? selectedRowBorderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;
    final background = selected
        ? (selectedRowColor ?? colors.primarySubtle)
        : (striped && index.isOdd ? colors.surfaceVariant : Colors.transparent);
    final selectedBorder = selected && selectedRowBorderColor != null
        ? BorderSide(color: selectedRowBorderColor!, width: 3)
        : BorderSide.none;
    final bottomBorder = isLast ? BorderSide.none : BorderSide(color: colors.divider);

    return Material(
      color: background,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
          decoration: BoxDecoration(
            border: Border(left: selectedBorder, bottom: bottomBorder),
          ),
          child: _TmTableRowLayout(columns: columns, cells: row.cells),
        ),
      ),
    );
  }
}

/// Distribuye las celdas de una fila según el `flex` de cada columna.
class _TmTableRowLayout extends StatelessWidget {
  const _TmTableRowLayout({required this.columns, required this.cells});

  final List<TmTableColumn> columns;
  final List<Widget> cells;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < columns.length; index++)
          Expanded(
            flex: columns[index].flex,
            child: Align(alignment: columns[index].alignment, child: cells[index]),
          ),
      ],
    );
  }
}
