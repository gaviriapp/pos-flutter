import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtros de búsqueda y estado para la tabla de combos.
class ComboFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({
    required this.selectedStatusFilterId,
    required this.onSearchChanged,
    required this.onStatusChanged,
    super.key,
  });

  /// Filtro de estado seleccionado. `0` todos, `1` activos, `2` inactivos.
  final int selectedStatusFilterId;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onSearchChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TmSearchBar(
            hint: 'Buscar por nombre o producto incluido...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onSearchChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        SizedBox(
          width: 220,
          child: TmDropdown(
            hint: 'Todos los estados',
            items: const [
              TmSelectItem(id: 0, name: 'Todos los estados'),
              TmSelectItem(id: 1, name: 'Activos'),
              TmSelectItem(id: 2, name: 'Inactivos'),
            ],
            value: selectedStatusFilterId,
            onChanged: onStatusChanged,
          ),
        ),
      ],
    );
  }
}
