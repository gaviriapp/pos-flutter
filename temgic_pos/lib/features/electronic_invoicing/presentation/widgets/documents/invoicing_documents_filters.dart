import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Barra de filtros del listado de documentos electrónicos.
class InvoicingDocumentsFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({
    required this.searchResetToken,
    required this.statusFilterId,
    required this.onQueryChanged,
    required this.onStatusChanged,
    required this.onClear,
    super.key,
  });

  /// Token para reiniciar el texto del buscador.
  final int searchResetToken;

  /// Filtro de estado seleccionado.
  final int statusFilterId;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  /// Callback para limpiar los filtros.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 360,
          child: TmSearchBar(
            key: ValueKey('invoicing-documents-search-$searchResetToken'),
            hint: 'Buscar factura, venta o cliente...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onQueryChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        SizedBox(
          width: 170,
          child: TmDropdown(
            hint: 'Estado',
            items: const [
              TmSelectItem(id: 0, name: 'Todos'),
              TmSelectItem(id: 1, name: 'Emitida'),
              TmSelectItem(id: 2, name: 'Pendiente'),
              TmSelectItem(id: 3, name: 'Con error'),
            ],
            value: statusFilterId,
            onChanged: onStatusChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.sm),
        TmButton(
          label: 'Limpiar filtros',
          variant: TmButtonVariant.ghost,
          size: TmButtonSize.small,
          onPressed: onClear,
        ),
      ],
    );
  }
}
