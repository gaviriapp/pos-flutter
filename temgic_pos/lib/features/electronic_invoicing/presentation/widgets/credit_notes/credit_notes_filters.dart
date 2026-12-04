import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtros del listado de notas crédito.
class CreditNotesFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({required this.statusFilterId, required this.onQueryChanged, required this.onStatusChanged, super.key});

  /// Estado seleccionado en el filtro.
  final int statusFilterId;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 360,
          child: TmSearchBar(
            hint: 'Buscar nota, factura o cliente...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onQueryChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        SizedBox(
          width: 230,
          child: TmDropdown(
            hint: 'Todos los estados',
            value: statusFilterId,
            items: const [
              TmSelectItem(id: 0, name: 'Todos los estados'),
              TmSelectItem(id: 1, name: 'Validadas'),
              TmSelectItem(id: 2, name: 'Pendientes'),
              TmSelectItem(id: 3, name: 'Rechazadas'),
            ],
            onChanged: onStatusChanged,
          ),
        ),
      ],
    );
  }
}
