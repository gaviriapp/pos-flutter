import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtros del listado de cierres de caja.
class CashClosuresFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({
    required this.searchResetToken,
    required this.responsibleFilterId,
    required this.resultFilterId,
    required this.responsibles,
    required this.onQueryChanged,
    required this.onResponsibleChanged,
    required this.onResultChanged,
    required this.onClear,
    super.key,
  });

  /// Token para reiniciar el buscador.
  final int searchResetToken;

  /// Responsable seleccionado.
  final int responsibleFilterId;

  /// Resultado seleccionado.
  final int resultFilterId;

  /// Responsables disponibles.
  final List<String> responsibles;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el responsable.
  final ValueChanged<int?> onResponsibleChanged;

  /// Callback al cambiar el resultado.
  final ValueChanged<int?> onResultChanged;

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
                  key: ValueKey('cash-closures-search-$searchResetToken'),
                  hint: 'Número de cierre...',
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
                    labelText: 'Responsable',
                    hint: 'Todos',
                    items: [
                      const TmSelectItem(id: 0, name: 'Todos'),
                      for (var index = 0; index < responsibles.length; index++)
                        TmSelectItem(id: index + 1, name: responsibles[index]),
                    ],
                    value: responsibleFilterId,
                    onChanged: onResponsibleChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmDropdown(
                    labelText: 'Resultado',
                    hint: 'Todos',
                    items: const [
                      TmSelectItem(id: 0, name: 'Todos'),
                      TmSelectItem(id: 1, name: 'Exacto'),
                      TmSelectItem(id: 2, name: 'Faltante'),
                      TmSelectItem(id: 3, name: 'Sobrante'),
                    ],
                    value: resultFilterId,
                    onChanged: onResultChanged,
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
