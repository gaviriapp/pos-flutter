import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Fila de lista de TEMGIC UI.
///
/// Estandariza tipografía, colores, estado seleccionado y divisor.
///
/// ## Ejemplo:
/// ```dart
/// TmListTile(
///   leading: const Icon(Icons.storefront_outlined),
///   title: 'Tienda Centro',
///   subtitle: 'Abierta hasta las 8:00 PM',
///   trailing: const Icon(Icons.chevron_right),
///   onTap: () {},
///   showDivider: true,
/// )
/// ```
class TmListTile extends StatelessWidget {
  /// Widget al inicio (ícono, avatar, etc.)
  final Widget? leading;

  /// Título de la fila
  final String title;

  /// Subtítulo opcional
  final String? subtitle;

  /// Widget al final (ícono, switch, etc.)
  final Widget? trailing;

  /// Callback al tocar
  final VoidCallback? onTap;

  /// Si la fila está seleccionada (tinte `primarySubtle`)
  final bool selected;

  /// Si es compacta
  final bool dense;

  /// Si muestra un divisor inferior
  final bool showDivider;

  /// Padding del contenido
  final EdgeInsetsGeometry? contentPadding;

  const TmListTile({
    super.key,
    required this.title,
    this.leading,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.selected = false,
    this.dense = false,
    this.showDivider = false,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final padding =
        contentPadding ?? EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: dense ? TmSpacing.xs : TmSpacing.sm);

    final row = Row(
      children: [
        if (leading != null) ...[leading!, const SizedBox(width: TmSpacing.md)],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: tm.textTheme.bodyMedium.copyWith(
                  color: selected ? colors.primary : colors.textPrimary,
                  fontWeight: selected ? FontWeight.w600 : null,
                ),
              ),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(subtitle!, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                ),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: TmSpacing.md), trailing!],
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: selected ? colors.primarySubtle : Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: padding, child: row),
          ),
        ),
        if (showDivider) Divider(height: 1, color: colors.divider),
      ],
    );
  }
}
