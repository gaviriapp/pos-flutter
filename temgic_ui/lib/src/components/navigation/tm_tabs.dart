import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../display/tm_badge.dart';
import 'models/tm_navigation_item.dart';

/// Tabs de navegación de TEMGIC UI (estilo underline).
///
/// Implementa [PreferredSizeWidget], por lo que se puede usar como
/// `TmAppBar(bottom: TmTabs(...))` o suelto.
///
/// ## Ejemplo:
/// ```dart
/// TmTabs(
///   items: const [
///     TmNavigationItem(label: 'Resumen'),
///     TmNavigationItem(label: 'Historial'),
///   ],
///   selectedIndex: 0,
///   onChanged: (index) {},
/// )
/// ```
class TmTabs extends StatelessWidget implements PreferredSizeWidget {
  /// Tabs
  final List<TmNavigationItem> items;

  /// Índice seleccionado (controlado)
  final int selectedIndex;

  /// Callback al cambiar de tab
  final ValueChanged<int>? onChanged;

  /// Si los tabs se pueden desplazar horizontalmente
  final bool scrollable;

  const TmTabs({super.key, required this.items, this.selectedIndex = 0, this.onChanged, this.scrollable = false});

  static const double _height = 48;

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    final tabs = List.generate(items.length, (index) => _buildTab(context, index));

    if (scrollable) {
      return SizedBox(
        height: _height,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: tabs),
        ),
      );
    }

    return SizedBox(
      height: _height,
      child: Row(children: tabs.map((tab) => Expanded(child: tab)).toList()),
    );
  }

  Widget _buildTab(BuildContext context, int index) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final item = items[index];
    final selected = index == selectedIndex;
    final enabled = item.enabled;
    final canTap = enabled && onChanged != null;

    final color = !enabled
        ? colors.textDisabled
        : selected
        ? colors.textPrimary
        : colors.textSecondary;

    return InkWell(
      onTap: canTap ? () => onChanged!(index) : null,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(TmSpacing.md, 0, TmSpacing.md, 2.5),
            child: SizedBox(
              height: _height - 2.5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.icon != null) ...[
                    Icon(item.icon, size: 18, color: color),
                    const SizedBox(width: TmSpacing.xxs),
                  ],
                  Text(item.label, style: tm.textTheme.bodySMMedium.copyWith(color: color)),
                  if (item.badge != null) ...[
                    const SizedBox(width: TmSpacing.xxs),
                    TmBadge.count(label: item.badge!, variant: enabled ? TmBadgeVariant.error : TmBadgeVariant.neutral),
                  ],
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 2.5,
              decoration: BoxDecoration(
                color: selected ? colors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(TmRadius.full),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
