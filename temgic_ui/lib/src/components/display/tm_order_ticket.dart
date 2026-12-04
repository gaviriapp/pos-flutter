import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_button.dart';
import '../feedback/tm_empty_state.dart';
import 'models/tm_ticket_summary_row.dart';
import 'tm_perforated_divider.dart';
import 'tm_summary.dart';
import 'tm_ticket_card.dart';

/// Ubicación de la nota general en [TmOrderTicket].
enum TmOrderTicketNotePosition {
  /// Persistente arriba del footer (siempre visible)
  fixedBottom,

  /// Persistente bajo el header (siempre visible)
  fixedTop,

  /// Dentro del área con scroll (junto a los ítems)
  scroll,
}

/// Panel de orden / ticket de TEMGIC UI.
///
/// Contenedor transversal para un carrito (cajero), una comanda de cocina
/// (KDS) o un resumen de pedido. Es solo UI: no calcula precios ni
/// impuestos, ni maneja estado. Todas las regiones son opcionales y se
/// ocultan si no se pasan:
/// - Header (número de orden, mesa, badge, acción editar)
/// - Lista de ítems (normalmente `TmTicketItem`) o estado vacío
/// - Nota general (normalmente `TmNote`)
/// - Desglose de precios (filas libres + total; el consumidor incluye el IVA)
/// - Footer de acciones (1 o N botones)
///
/// El header y el footer se mantienen fijos; los ítems y el desglose
/// scrollean juntos. La nota general se ubica con [notePosition] y por
/// defecto queda persistente arriba del footer.
///
/// Si no se pasa [summary] ni [totalValue], el desglose no se muestra: así el
/// mismo componente sirve para cocina (sin precios) y para caja (con precios).
///
/// ## Ejemplo (cajero, con precios):
/// ```dart
/// TmOrderTicket(
///   title: 'Order# 100084',
///   subtitle: 'En sitio • Mesa 04 | 3 personas',
///   badge: const TmBadge(label: 'Mesa #04'),
///   onEdit: () {},
///   items: [
///     TmTicketItem(
///       title: 'Crispy Chicken Tenders',
///       quantity: 2,
///       price: '\$16.00',
///       onQuantityChanged: (q) {},
///       onRemove: () {},
///     ),
///   ],
///   note: const TmNote(label: 'Nota', message: 'Sin cebolla'),
///   summary: const [TmTicketSummaryRow(label: 'Subtotal', value: '\$16.00')],
///   totalValue: '\$16.00',
///   actions: [
///     TmButton(label: 'Vaciar', variant: TmButtonVariant.outlined, onPressed: () {}),
///     TmButton(label: 'Enviar a cocina', onPressed: () {}),
///   ],
/// )
/// ```
class TmOrderTicket extends StatelessWidget {
  // ========== HEADER ==========

  /// Título (ej. `Order# 100084`)
  final String? title;

  /// Widget de título custom (tiene prioridad sobre [title])
  final Widget? titleWidget;

  /// Subtítulo (ej. `En sitio • Mesa 04 | 3 personas`)
  final String? subtitle;

  /// Ícono del subtítulo
  final IconData? subtitleIcon;

  /// Badge del header (ej. `TmBadge` con `Mesa #04`)
  final Widget? badge;

  /// Callback de la acción editar (null = sin botón)
  final VoidCallback? onEdit;

  /// Texto del botón editar
  final String editLabel;

  /// Header custom (tiene prioridad sobre todo lo anterior)
  final Widget? header;

  // ========== ITEMS ==========

  /// Ítems del ticket (normalmente `TmTicketItem`)
  final List<Widget> items;

  /// Estado vacío custom (default: `TmEmptyState` con [emptyTitle] etc.)
  final Widget? emptyState;

  /// Ícono del estado vacío
  final IconData? emptyIcon;

  /// Título del estado vacío
  final String emptyTitle;

  /// Descripción del estado vacío
  final String? emptyDescription;

  /// Acción del estado vacío
  final Widget? emptyAction;

  /// Separación vertical entre ítems (evita que el contenido quede pegado al
  /// `TmPerforatedDivider` del ítem anterior)
  final double itemSpacing;

  // ========== NOTE ==========

  /// Nota general (normalmente `TmNote`)
  final Widget? note;

  /// Ubicación de la nota general (default: persistente arriba del footer)
  final TmOrderTicketNotePosition notePosition;

  // ========== SUMMARY ==========

  /// Filas del desglose de precios (sin total). Vacío o sin ítems = sin
  /// desglose.
  final List<TmTicketSummaryRow> summary;

  /// Etiqueta del total
  final String totalLabel;

  /// Valor del total (null = sin bloque de total)
  final String? totalValue;

  /// Caption bajo la etiqueta del total (ej. `Impuestos incluidos`)
  final String? totalCaption;

  // ========== FOOTER ==========

  /// Botones de acción (se distribuyen en fila). Vacío = sin footer
  final List<Widget> actions;

  /// Footer custom (tiene prioridad sobre [actions])
  final Widget? footer;

  // ========== LAYOUT ==========

  /// Alto del panel. Si es null, el panel se ajusta al contenido (sin scroll)
  final double? height;

  /// Padding del contenido
  final EdgeInsetsGeometry padding;

  /// Forma del borde inferior
  final TmTicketEdge edge;

  /// Alto del borde dentado
  final double toothHeight;

  /// Ancho del borde dentado
  final double toothWidth;

  /// Si dibuja la sombra
  final bool showShadow;

  /// Color de fondo del ticket (default `surface`)
  final Color? color;

  const TmOrderTicket({
    super.key,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.subtitleIcon,
    this.badge,
    this.onEdit,
    this.editLabel = 'Editar',
    this.header,
    this.items = const [],
    this.emptyState,
    this.emptyIcon,
    this.emptyTitle = 'Sin ítems',
    this.emptyDescription,
    this.emptyAction,
    this.itemSpacing = TmSpacing.sm,
    this.note,
    this.notePosition = TmOrderTicketNotePosition.fixedBottom,
    this.summary = const [],
    this.totalLabel = 'TOTAL',
    this.totalValue,
    this.totalCaption,
    this.actions = const [],
    this.footer,
    this.height,
    this.padding = const EdgeInsets.all(TmSpacing.md),
    this.edge = TmTicketEdge.zigzag,
    this.toothHeight = 8,
    this.toothWidth = 12,
    this.showShadow = true,
    this.color,
  });

  /// Preset de caja/cajero: header con editar + desglose de precios + 2 botones.
  factory TmOrderTicket.cart({
    Key? key,
    String? title,
    Widget? titleWidget,
    String? subtitle,
    IconData? subtitleIcon,
    Widget? badge,
    VoidCallback? onEdit,
    String editLabel = 'Editar',
    Widget? header,
    List<Widget> items = const [],
    Widget? emptyState,
    IconData? emptyIcon,
    String emptyTitle = 'Carrito vacío',
    String? emptyDescription,
    Widget? emptyAction,
    double itemSpacing = TmSpacing.sm,
    Widget? note,
    TmOrderTicketNotePosition notePosition = TmOrderTicketNotePosition.fixedBottom,
    List<TmTicketSummaryRow> summary = const [],
    String totalLabel = 'TOTAL',
    String? totalValue,
    String? totalCaption,
    List<Widget> actions = const [],
    double? height,
    EdgeInsetsGeometry padding = const EdgeInsets.all(TmSpacing.md),
    bool showShadow = true,
    Color? color,
  }) {
    return TmOrderTicket(
      key: key,
      title: title,
      titleWidget: titleWidget,
      subtitle: subtitle,
      subtitleIcon: subtitleIcon,
      badge: badge,
      onEdit: onEdit,
      editLabel: editLabel,
      header: header,
      items: items,
      emptyState: emptyState,
      emptyIcon: emptyIcon,
      emptyTitle: emptyTitle,
      emptyDescription: emptyDescription,
      emptyAction: emptyAction,
      itemSpacing: itemSpacing,
      note: note,
      notePosition: notePosition,
      summary: summary,
      totalLabel: totalLabel,
      totalValue: totalValue,
      totalCaption: totalCaption,
      actions: actions,
      height: height,
      padding: padding,
      showShadow: showShadow,
      color: color,
    );
  }

  /// Preset de cocina (KDS): header simple, solo lectura, sin precios ni
  /// desglose y con un único botón de acción.
  factory TmOrderTicket.kds({
    Key? key,
    String? title,
    Widget? titleWidget,
    String? subtitle,
    IconData? subtitleIcon,
    Widget? badge,
    Widget? header,
    List<Widget> items = const [],
    Widget? emptyState,
    IconData? emptyIcon,
    String emptyTitle = 'Sin comandas',
    String? emptyDescription,
    Widget? emptyAction,
    double itemSpacing = TmSpacing.sm,
    Widget? note,
    TmOrderTicketNotePosition notePosition = TmOrderTicketNotePosition.fixedBottom,
    required Widget action,
    double? height,
    EdgeInsetsGeometry padding = const EdgeInsets.all(TmSpacing.md),
    bool showShadow = true,
    Color? color,
  }) {
    return TmOrderTicket(
      key: key,
      title: title,
      titleWidget: titleWidget,
      subtitle: subtitle,
      subtitleIcon: subtitleIcon,
      badge: badge,
      header: header,
      items: items,
      emptyState: emptyState,
      emptyIcon: emptyIcon,
      emptyTitle: emptyTitle,
      emptyDescription: emptyDescription,
      emptyAction: emptyAction,
      itemSpacing: itemSpacing,
      note: note,
      notePosition: notePosition,
      actions: [action],
      height: height,
      padding: padding,
      showShadow: showShadow,
      color: color,
    );
  }

  bool get _hasItems => items.isNotEmpty;

  bool get _hasHeader =>
      header != null || title != null || titleWidget != null || subtitle != null || badge != null || onEdit != null;

  bool get _hasSummary => _hasItems && (summary.isNotEmpty || totalValue != null);

  bool get _hasFooter => footer != null || actions.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    final ticket = TmTicketCard(
      edge: edge,
      toothHeight: toothHeight,
      toothWidth: toothWidth,
      showShadow: showShadow,
      padding: padding,
      color: color,
      child: Column(
        mainAxisSize: height == null ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_hasHeader) ...[
            _OrderTicketHeader(this),
            const SizedBox(height: TmSpacing.sm),
            const TmPerforatedDivider(),
            const SizedBox(height: TmSpacing.sm),
          ],
          if (note != null && notePosition == TmOrderTicketNotePosition.fixedTop) ...[
            note!,
            const SizedBox(height: TmSpacing.sm),
          ],
          _OrderTicketBody(this),
          if (note != null && notePosition == TmOrderTicketNotePosition.fixedBottom) ...[
            const SizedBox(height: TmSpacing.sm),
            note!,
          ],
          if (_hasFooter) ...[
            const SizedBox(height: TmSpacing.sm),
            Divider(height: 1, color: colors.divider),
            const SizedBox(height: TmSpacing.sm),
            _buildFooter(),
          ],
        ],
      ),
    );

    if (height == null) {
      return ticket;
    }

    return SizedBox(height: height, child: ticket);
  }

  Widget _buildFooter() {
    if (footer != null) {
      return footer!;
    }

    final children = <Widget>[];
    for (var i = 0; i < actions.length; i++) {
      if (i > 0) {
        children.add(const SizedBox(width: TmSpacing.sm));
      }
      children.add(Expanded(child: actions[i]));
    }

    return Row(children: children);
  }
}

class _OrderTicketHeader extends StatelessWidget {
  const _OrderTicketHeader(this.ticket);

  final TmOrderTicket ticket;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    if (ticket.header != null) {
      return ticket.header!;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child:
                  ticket.titleWidget ??
                  Text(
                    ticket.title ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                  ),
            ),
            if (ticket.badge != null) ...[const SizedBox(width: TmSpacing.xs), ticket.badge!],
            if (ticket.onEdit != null) ...[
              const SizedBox(width: TmSpacing.xs),
              TmButton(
                label: ticket.editLabel,
                variant: TmButtonVariant.outlined,
                size: TmButtonSize.small,
                prefixIcon: const Icon(Icons.edit_outlined),
                onPressed: ticket.onEdit,
              ),
            ],
          ],
        ),
        if (ticket.subtitle != null) ...[
          const SizedBox(height: TmSpacing.xxs),
          Row(
            children: [
              if (ticket.subtitleIcon != null) ...[
                Icon(ticket.subtitleIcon, size: TmSizes.iconSm, color: colors.textSecondary),
                const SizedBox(width: TmSpacing.xxs),
              ],
              Flexible(
                child: Text(ticket.subtitle!, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _OrderTicketBody extends StatelessWidget {
  const _OrderTicketBody(this.ticket);

  final TmOrderTicket ticket;

  @override
  Widget build(BuildContext context) {
    if (!ticket._hasItems) {
      final content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ticket.note != null && ticket.notePosition == TmOrderTicketNotePosition.scroll) ...[
            ticket.note!,
            const SizedBox(height: TmSpacing.sm),
          ],
          _buildEmpty(),
        ],
      );

      if (ticket.height == null) {
        return content;
      }

      return Expanded(child: Center(child: content));
    }

    final children = <Widget>[];
    for (var i = 0; i < ticket.items.length; i++) {
      if (i > 0) {
        children.add(SizedBox(height: ticket.itemSpacing));
      }
      children.add(ticket.items[i]);
    }

    if (ticket.note != null && ticket.notePosition == TmOrderTicketNotePosition.scroll) {
      children
        ..add(const SizedBox(height: TmSpacing.sm))
        ..add(ticket.note!);
    }

    if (ticket._hasSummary) {
      children
        ..add(const SizedBox(height: TmSpacing.sm))
        ..add(const TmPerforatedDivider())
        ..add(const SizedBox(height: TmSpacing.sm))
        ..add(
          TmSummary(
            rows: ticket.summary,
            totalLabel: ticket.totalLabel,
            totalValue: ticket.totalValue,
            totalCaption: ticket.totalCaption,
          ),
        );
    }

    if (ticket.height == null) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: children);
    }

    return Expanded(
      child: ListView(padding: EdgeInsets.zero, children: children),
    );
  }

  Widget _buildEmpty() {
    return ticket.emptyState ??
        TmEmptyState(
          icon: ticket.emptyIcon ?? Icons.receipt_long_outlined,
          title: ticket.emptyTitle,
          description: ticket.emptyDescription,
          action: ticket.emptyAction,
        );
  }
}
