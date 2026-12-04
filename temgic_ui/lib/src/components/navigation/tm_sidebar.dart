import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../display/tm_badge.dart';
import 'models/tm_navigation_item.dart';

/// Sidebar de navegación de TEMGIC UI (web/desktop).
///
/// Con `collapsed: true` se convierte en un rail (solo iconos con tooltip).
/// La selección es controlada ([selectedIndex] + [onSelect]), ideal para
/// integrarla con go_router.
///
/// ## Ejemplo:
/// ```dart
/// TmSidebar(
///   items: const [
///     TmNavigationItem(icon: Icons.home_outlined, label: 'Inicio'),
///     TmNavigationItem(icon: Icons.receipt_long_outlined, label: 'Pedidos', badge: '3'),
///   ],
///   selectedIndex: 0,
///   onSelect: (index) {},
///   collapsed: false,
/// )
/// ```
class TmSidebar extends StatelessWidget {
  /// Ítems de navegación
  final List<TmNavigationItem> items;

  /// Índice seleccionado (controlado)
  final int selectedIndex;

  /// Callback al seleccionar un ítem
  final ValueChanged<int>? onSelect;

  /// Si está colapsado (modo rail)
  final bool collapsed;

  /// Ancho expandido
  final double expandedWidth;

  /// Ancho colapsado (rail)
  final double collapsedWidth;

  /// Widget opcional en la parte superior
  final Widget? header;

  /// Widget opcional en la parte inferior
  final Widget? footer;

  const TmSidebar({
    super.key,
    required this.items,
    this.selectedIndex = 0,
    this.onSelect,
    this.collapsed = false,
    this.expandedWidth = 260,
    this.collapsedWidth = 72,
    this.header,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Container(
      width: collapsed ? collapsedWidth : expandedWidth,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(right: BorderSide(color: colors.divider)),
      ),
      child: Column(
        children: [
          if (header != null) Padding(padding: const EdgeInsets.all(TmSpacing.md), child: header),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: TmSpacing.xs),
              itemCount: items.length,
              itemBuilder: (context, index) => _buildItem(context, index),
            ),
          ),
          if (footer != null) Padding(padding: const EdgeInsets.all(TmSpacing.md), child: footer),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final item = items[index];
    final selected = index == selectedIndex;
    final enabled = item.enabled;
    final canTap = enabled && onSelect != null;

    final labelColor = !enabled
        ? colors.textDisabled
        : selected
        ? colors.primary
        : colors.textSecondary;
    final iconColor = !enabled
        ? colors.iconDisabled
        : selected
        ? colors.primary
        : colors.iconSecondary;

    Widget iconWidget = Icon(item.icon ?? Icons.circle_outlined, size: TmSizes.iconMd, color: iconColor);

    if (collapsed && item.badge != null) {
      iconWidget = Stack(
        clipBehavior: Clip.none,
        children: [
          iconWidget,
          Positioned(
            right: -4,
            top: -4,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: enabled ? colors.error : colors.iconDisabled,
                shape: BoxShape.circle,
                border: Border.all(color: colors.surface, width: 1.5),
              ),
            ),
          ),
        ],
      );
    }

    final Widget content;
    if (collapsed) {
      content = Tooltip(
        message: item.label,
        child: Center(child: iconWidget),
      );
    } else {
      content = Row(
        children: [
          iconWidget,
          const SizedBox(width: TmSpacing.sm),
          Expanded(
            child: Text(
              item.label,
              overflow: TextOverflow.ellipsis,
              style: tm.textTheme.bodySMMedium.copyWith(color: labelColor),
            ),
          ),
          if (item.badge != null)
            TmBadge.count(label: item.badge!, variant: enabled ? TmBadgeVariant.error : TmBadgeVariant.neutral),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs, vertical: 2),
      child: Material(
        color: selected ? colors.primarySubtle : Colors.transparent,
        borderRadius: BorderRadius.circular(TmRadius.sm),
        child: InkWell(
          onTap: canTap ? () => onSelect!(index) : null,
          borderRadius: BorderRadius.circular(TmRadius.sm),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: TmSpacing.sm, vertical: TmSpacing.xs + 2),
            child: content,
          ),
        ),
      ),
    );
  }
}
