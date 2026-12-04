import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import 'tm_card.dart';

/// Variantes de color del bloque destacado de [TmStatusCard].
enum TmStatusVariant { neutral, info, success, warning, error }

/// Card de estado/información de TEMGIC UI.
///
/// Card genérica con header (título + subtítulo con ícono), un bloque
/// destacado (label, valor y descripción) y footer con dos textos. Sirve para
/// pedidos, pagos, mesas, envíos y cualquier resumen similar.
///
/// ## Ejemplo (pedido):
/// ```dart
/// TmStatusCard(
///   title: 'Order ID #100084',
///   subtitle: 'En sitio',
///   subtitleIcon: Icons.table_restaurant_outlined,
///   highlightLabel: 'Hora del pedido',
///   highlightValue: 'Confirmado',
///   highlightVariant: TmStatusVariant.info,
///   highlightDescription: '05/07/2025 | 8:04 PM',
///   footerLeft: '2 artículos',
///   footerRight: 'En sitio',
///   selected: true,
///   onTap: () {},
/// )
/// ```
class TmStatusCard extends StatelessWidget {
  /// Título (ej. `Order ID #100084`)
  final String title;

  /// Widget de título custom (tiene prioridad sobre [title])
  final Widget? titleWidget;

  /// Subtítulo (ej. `En sitio`)
  final String? subtitle;

  /// Ícono del subtítulo
  final IconData? subtitleIcon;

  /// Label del bloque destacado (ej. `Hora del pedido`)
  final String? highlightLabel;

  /// Valor del bloque destacado (ej. `Confirmado`)
  final String highlightValue;

  /// Variante de color del bloque destacado
  final TmStatusVariant highlightVariant;

  /// Descripción del bloque destacado (ej. fecha/hora)
  final String? highlightDescription;

  /// Texto del footer a la izquierda (ej. `2 artículos`)
  final String? footerLeft;

  /// Texto del footer a la derecha (ej. `En sitio`)
  final String? footerRight;

  /// Si la card está seleccionada
  final bool selected;

  /// Callback al tocar
  final VoidCallback? onTap;

  /// Padding interno
  final EdgeInsetsGeometry padding;

  const TmStatusCard({
    super.key,
    required this.title,
    this.titleWidget,
    this.subtitle,
    this.subtitleIcon,
    this.highlightLabel,
    required this.highlightValue,
    this.highlightVariant = TmStatusVariant.neutral,
    this.highlightDescription,
    this.footerLeft,
    this.footerRight,
    this.selected = false,
    this.onTap,
    this.padding = const EdgeInsets.all(TmSpacing.md),
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final (Color highlightBackground, Color highlightForeground) = switch (highlightVariant) {
      TmStatusVariant.neutral => (colors.surfaceVariant, colors.textPrimary),
      TmStatusVariant.info => (colors.secondarySubtle, colors.secondaryHover),
      TmStatusVariant.success => (colors.successSubtle, colors.successHover),
      TmStatusVariant.warning => (colors.warningSubtle, colors.warningHover),
      TmStatusVariant.error => (colors.errorSubtle, colors.errorHover),
    };

    return TmCard(
      variant: TmCardVariant.outlined,
      selected: selected,
      onTap: onTap,
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context, tm),
          const SizedBox(height: TmSpacing.sm),
          Divider(height: 1, color: colors.divider),
          const SizedBox(height: TmSpacing.sm),
          _buildHighlight(context, tm, background: highlightBackground, foreground: highlightForeground),
          if (footerLeft != null || footerRight != null) ...[const SizedBox(height: TmSpacing.sm), _buildFooter(tm)],
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, TmThemeData tm) {
    final colors = tm.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (titleWidget != null)
          titleWidget!
        else
          Text(
            title,
            textAlign: TextAlign.center,
            style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
          ),
        if (subtitle != null) ...[
          const SizedBox(height: TmSpacing.xxs),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (subtitleIcon != null) ...[
                Icon(subtitleIcon, size: 16, color: colors.primary),
                const SizedBox(width: TmSpacing.xxs),
              ],
              Flexible(
                child: Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildHighlight(BuildContext context, TmThemeData tm, {required Color background, required Color foreground}) {
    final colors = tm.colors;
    final valueStyle = tm.textTheme.label.copyWith(color: foreground, fontWeight: FontWeight.w600);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(TmSpacing.sm),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(TmRadius.sm)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (highlightLabel != null)
            Row(
              children: [
                Expanded(
                  child: Text(
                    highlightLabel!.toUpperCase(),
                    style: tm.textTheme.label.copyWith(color: colors.textTertiary),
                  ),
                ),
                Text(highlightValue, style: valueStyle),
              ],
            )
          else
            Text(highlightValue, style: valueStyle),
          if (highlightDescription != null) ...[
            const SizedBox(height: TmSpacing.xxs),
            Text(highlightDescription!, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
          ],
        ],
      ),
    );
  }

  Widget _buildFooter(TmThemeData tm) {
    final style = tm.textTheme.labelRegular.copyWith(color: tm.colors.textSecondary);

    return Row(
      children: [
        if (footerLeft != null) Expanded(child: Text(footerLeft!, style: style)),
        if (footerRight != null) Text(footerRight!, style: style),
      ],
    );
  }
}
