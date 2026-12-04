import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Barra de filtros del listado de transacciones.
class SalesTransactionsFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({
    required this.searchResetToken,
    required this.paymentMethodFilterId,
    required this.orderTypeFilterId,
    required this.documentStatusFilterId,
    required this.onQueryChanged,
    required this.onPaymentMethodChanged,
    required this.onOrderTypeChanged,
    required this.onDocumentStatusChanged,
    required this.onClear,
    super.key,
  });

  /// Token para reiniciar el texto del buscador.
  final int searchResetToken;

  /// Filtro de método de pago.
  final int paymentMethodFilterId;

  /// Filtro de tipo de pedido.
  final int orderTypeFilterId;

  /// Filtro de estado del documento.
  final int documentStatusFilterId;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el método de pago.
  final ValueChanged<int?> onPaymentMethodChanged;

  /// Callback al cambiar el tipo de pedido.
  final ValueChanged<int?> onOrderTypeChanged;

  /// Callback al cambiar el estado del documento.
  final ValueChanged<int?> onDocumentStatusChanged;

  /// Callback para limpiar los filtros.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Buscar', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary)),
                const SizedBox(height: TmSpacing.xxs),
                TmSearchBar(
                  key: ValueKey('sales-transactions-search-$searchResetToken'),
                  hint: 'Buscar venta, factura o documento',
                  debounce: const Duration(milliseconds: 150),
                  onQueryChanged: onQueryChanged,
                ),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TmDropdown(
                    labelText: 'Método de pago',
                    hint: 'Todos',
                    items: const [
                      TmSelectItem(id: 0, name: 'Todos'),
                      TmSelectItem(id: 1, name: 'Efectivo'),
                      TmSelectItem(id: 2, name: 'Transferencia'),
                    ],
                    value: paymentMethodFilterId,
                    onChanged: onPaymentMethodChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmDropdown(
                    labelText: 'Tipo de pedido',
                    hint: 'Todos',
                    items: const [
                      TmSelectItem(id: 0, name: 'Todos'),
                      TmSelectItem(id: 1, name: 'En el local'),
                      TmSelectItem(id: 2, name: 'Para llevar'),
                      TmSelectItem(id: 3, name: 'Domicilio'),
                    ],
                    value: orderTypeFilterId,
                    onChanged: onOrderTypeChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmDropdown(
                    labelText: 'Estado',
                    hint: 'Todos',
                    items: const [
                      TmSelectItem(id: 0, name: 'Todos'),
                      TmSelectItem(id: 1, name: 'Emitida'),
                      TmSelectItem(id: 2, name: 'Pendiente'),
                      TmSelectItem(id: 3, name: 'Error'),
                    ],
                    value: documentStatusFilterId,
                    onChanged: onDocumentStatusChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.sm),
                Padding(
                  padding: const EdgeInsets.only(top: TmSpacing.lg),
                  child: TmButton(
                    label: 'Limpiar filtros',
                    variant: TmButtonVariant.ghost,
                    size: TmButtonSize.small,
                    onPressed: onClear,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
