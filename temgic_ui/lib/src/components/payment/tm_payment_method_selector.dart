import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import '../selection/models/tm_select_item.dart';
import 'tm_payment_method_tile.dart';

/// Layout de [TmPaymentMethodSelector].
enum TmPaymentMethodLayout {
  /// Tiles apilados a ancho completo
  column,

  /// Tiles en filas (ancho fijo)
  wrap,

  /// Grilla de columnas fijas
  grid,
}

/// Selector de método de pago de TEMGIC UI (selección única).
///
/// Recibe una lista de [TmSelectItem] y devuelve el `id` del seleccionado.
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName] con `FormControl<int>`).
///
/// ## Ejemplo:
/// ```dart
/// TmPaymentMethodSelector(
///   labelText: 'Método de pago',
///   items: const [
///     TmSelectItem(id: 1, name: 'Efectivo', icon: Icons.payments_outlined),
///     TmSelectItem(id: 2, name: 'Tarjeta', icon: Icons.credit_card),
///   ],
///   value: 1,
///   onChanged: (id) {},
/// )
/// ```
class TmPaymentMethodSelector extends StatelessWidget {
  /// Métodos de pago
  final List<TmSelectItem> items;

  /// Id seleccionado (modo plano)
  final int? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<int?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<int>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Label que aparece arriba
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el selector está habilitado (modo plano)
  final bool enabled;

  /// Layout de los tiles
  final TmPaymentMethodLayout layout;

  /// Columnas (solo en [TmPaymentMethodLayout.grid])
  final int columns;

  /// Espacio entre tiles
  final double spacing;

  /// Ancho de cada tile (solo en [TmPaymentMethodLayout.wrap])
  final double itemWidth;

  /// Alto de cada tile (solo en [TmPaymentMethodLayout.grid])
  final double itemHeight;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmPaymentMethodSelector({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.layout = TmPaymentMethodLayout.column,
    this.columns = 2,
    this.spacing = TmSpacing.sm,
    this.itemWidth = 160,
    this.itemHeight = 76,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<int>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: _buildOptions(state),
        );
      },
    );
  }

  Widget _buildOptions(TmFieldState<int> state) {
    final tiles = <Widget>[
      for (final item in items)
        TmPaymentMethodTile(
          item: item,
          selected: state.value == item.id,
          enabled: state.enabled,
          onTap: state.onChanged == null ? null : () => state.onChanged!(item.id),
        ),
    ];

    switch (layout) {
      case TmPaymentMethodLayout.column:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < tiles.length; i++) ...[if (i > 0) SizedBox(height: spacing), tiles[i]],
          ],
        );
      case TmPaymentMethodLayout.wrap:
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [for (final tile in tiles) SizedBox(width: itemWidth, child: tile)],
        );
      case TmPaymentMethodLayout.grid:
        return _buildGrid(tiles);
    }
  }

  Widget _buildGrid(List<Widget> tiles) {
    final rows = <Widget>[];
    for (var start = 0; start < tiles.length; start += columns) {
      if (start > 0) {
        rows.add(SizedBox(height: spacing));
      }

      final rowChildren = <Widget>[];
      for (var column = 0; column < columns; column++) {
        if (column > 0) {
          rowChildren.add(SizedBox(width: spacing));
        }
        final index = start + column;
        rowChildren.add(
          Expanded(
            child: index < tiles.length ? SizedBox(height: itemHeight, child: tiles[index]) : const SizedBox.shrink(),
          ),
        );
      }

      rows.add(Row(children: rowChildren));
    }

    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: rows);
  }
}
