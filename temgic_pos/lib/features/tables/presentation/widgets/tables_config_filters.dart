import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtros del listado de mesas.
class TablesConfigFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({required this.statusFilterId, required this.onQueryChanged, required this.onStatusChanged, super.key});

  /// Estado seleccionado.
  final int statusFilterId;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: TmSearchBar(
            hint: 'Buscar mesa...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onQueryChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        SizedBox(
          width: 220,
          child: TmDropdown(
            labelText: 'Estado',
            hint: 'Todas',
            items: const [
              TmSelectItem(id: 0, name: 'Todas'),
              TmSelectItem(id: 1, name: 'Activas'),
              TmSelectItem(id: 2, name: 'Inactivas'),
            ],
            value: statusFilterId,
            onChanged: onStatusChanged,
          ),
        ),
      ],
    );
  }
}
