import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_icon_button.dart';

/// Variantes de [TmPagination].
enum TmPaginationVariant {
  /// Números de página con ellipsis y prev/next
  full,

  /// Solo prev/next con el contador "X de N"
  compact,
}

/// Paginación de TEMGIC UI para tablas y listas.
///
/// ## Ejemplos:
/// ```dart
/// TmPagination(page: 1, totalPages: 10, onPageChanged: (page) {})
/// TmPagination(
///   page: 1,
///   totalPages: 10,
///   variant: TmPaginationVariant.compact,
///   onPageChanged: (page) {},
/// )
/// ```
class TmPagination extends StatelessWidget {
  /// Página actual (1-based)
  final int page;

  /// Total de páginas
  final int totalPages;

  /// Callback al cambiar de página
  final ValueChanged<int>? onPageChanged;

  /// Variante visual
  final TmPaginationVariant variant;

  /// Páginas visibles alrededor de la actual
  final int siblingCount;

  /// Si la página activa usa fondo sólido del color primario.
  final bool solidSelected;

  const TmPagination({
    super.key,
    required this.page,
    required this.totalPages,
    this.onPageChanged,
    this.variant = TmPaginationVariant.full,
    this.siblingCount = 1,
    this.solidSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) {
      return const SizedBox.shrink();
    }

    final current = page.clamp(1, totalPages);

    return switch (variant) {
      TmPaginationVariant.full => _buildFull(context, current),
      TmPaginationVariant.compact => _buildCompact(context, current),
    };
  }

  Widget _buildCompact(BuildContext context, int current) {
    final tm = TmTheme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _navButton(
          context,
          Icons.chevron_left,
          'Anterior',
          current > 1 ? () => onPageChanged?.call(current - 1) : null,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: TmSpacing.sm),
          child: Text('$current de $totalPages', style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
        ),
        _navButton(
          context,
          Icons.chevron_right,
          'Siguiente',
          current < totalPages ? () => onPageChanged?.call(current + 1) : null,
        ),
      ],
    );
  }

  Widget _buildFull(BuildContext context, int current) {
    final tm = TmTheme.of(context);
    final items = _pageItems(current);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _navButton(
          context,
          Icons.chevron_left,
          'Anterior',
          current > 1 ? () => onPageChanged?.call(current - 1) : null,
        ),
        const SizedBox(width: TmSpacing.xxs),
        for (final item in items) ...[
          if (item == null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs),
              child: Text('…', style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textTertiary)),
            )
          else
            _pageButton(context, item, selected: item == current),
          const SizedBox(width: TmSpacing.xxs),
        ],
        _navButton(
          context,
          Icons.chevron_right,
          'Siguiente',
          current < totalPages ? () => onPageChanged?.call(current + 1) : null,
        ),
      ],
    );
  }

  List<int?> _pageItems(int current) {
    final pages = <int>{1, totalPages};
    for (var i = current - siblingCount; i <= current + siblingCount; i++) {
      if (i >= 1 && i <= totalPages) {
        pages.add(i);
      }
    }

    final sorted = pages.toList()..sort();
    final items = <int?>[];
    for (var i = 0; i < sorted.length; i++) {
      if (i > 0 && sorted[i] - sorted[i - 1] > 1) {
        items.add(null);
      }
      items.add(sorted[i]);
    }
    return items;
  }

  Widget _navButton(BuildContext context, IconData icon, String tooltip, VoidCallback? onPressed) {
    return TmIconButton(
      icon: icon,
      tooltip: tooltip,
      variant: TmButtonVariant.ghost,
      size: TmButtonSize.small,
      onPressed: onPressed,
    );
  }

  Widget _pageButton(BuildContext context, int value, {required bool selected}) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final background = selected ? (solidSelected ? colors.primary : colors.primarySubtle) : Colors.transparent;
    final foreground = selected ? (solidSelected ? colors.onPrimary : colors.primary) : colors.textSecondary;

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(TmRadius.sm),
      child: InkWell(
        onTap: selected ? null : () => onPageChanged?.call(value),
        borderRadius: BorderRadius.circular(TmRadius.sm),
        child: Container(
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs),
          child: Text('$value', style: tm.textTheme.bodySMMedium.copyWith(color: foreground)),
        ),
      ),
    );
  }
}
