import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_button.dart';
import 'tm_filter_chip.dart';

/// Barra de filtros de TEMGIC UI.
///
/// Fila scrollable de [TmFilterChip] con acciones fijas a la derecha:
/// "Limpiar" (visible si hay algún chip seleccionado) y "Filtros" (para que
/// la app abra el sheet de filtros avanzados).
///
/// ## Ejemplo:
/// ```dart
/// TmFilterBar(
///   chips: [
///     TmFilterChip(label: 'Disponibles', selected: true, onSelected: (_) {}),
///     TmFilterChip(label: 'Ofertas', onSelected: (_) {}),
///   ],
///   onClearAll: () {},
///   onOpenFilters: () {},
/// )
/// ```
class TmFilterBar extends StatelessWidget {
  /// Chips de filtro
  final List<TmFilterChip> chips;

  /// Callback del botón "Filtros" (no se muestra si es null)
  final VoidCallback? onOpenFilters;

  /// Callback del botón "Limpiar" (visible si hay chips seleccionados)
  final VoidCallback? onClearAll;

  /// Texto del botón de filtros
  final String filtersLabel;

  /// Texto del botón de limpiar
  final String clearLabel;

  const TmFilterBar({
    super.key,
    required this.chips,
    this.onOpenFilters,
    this.onClearAll,
    this.filtersLabel = 'Filtros',
    this.clearLabel = 'Limpiar',
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final hasSelection = chips.any((chip) => chip.selected);

    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < chips.length; i++) ...[if (i > 0) const SizedBox(width: TmSpacing.xs), chips[i]],
              ],
            ),
          ),
        ),
        if (hasSelection && onClearAll != null) ...[
          const SizedBox(width: TmSpacing.xs),
          TextButton(
            onPressed: onClearAll,
            child: Text(clearLabel, style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.primary)),
          ),
        ],
        if (onOpenFilters != null) ...[
          const SizedBox(width: TmSpacing.xs),
          TmButton(
            label: filtersLabel,
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            prefixIcon: const Icon(Icons.tune, size: 18),
            onPressed: onOpenFilters,
          ),
        ],
      ],
    );
  }
}
