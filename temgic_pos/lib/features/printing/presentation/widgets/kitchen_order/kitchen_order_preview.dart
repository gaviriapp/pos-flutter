import 'package:flutter/material.dart';
import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_preview_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista previa de la comanda de cocina.
class KitchenOrderPreview extends StatelessWidget {
  /// Crea la vista previa.
  const new({
    required this.data,
    required this.textSize,
    required this.groupSameProducts,
    required this.highlightPreparationNotes,
    required this.showOrderTaker,
    super.key,
  });

  /// Datos de la comanda.
  final KitchenOrderPreviewData data;

  /// Tamaño del texto.
  final KitchenOrderTextSize textSize;

  /// Si agrupa productos iguales.
  final bool groupSameProducts;

  /// Si resalta las notas de preparación.
  final bool highlightPreparationNotes;

  /// Si muestra quién tomó el pedido.
  final bool showOrderTaker;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isLarge = textSize == KitchenOrderTextSize.large;

    final tableStyle = isLarge ? tm.textTheme.headingXL : tm.textTheme.headingLG;
    final itemStyle = (isLarge ? tm.textTheme.bodyMedium : tm.textTheme.bodySMMedium).copyWith(
      color: colors.textPrimary,
    );
    final noteStyle = highlightPreparationNotes
        ? (isLarge ? tm.textTheme.bodySemiBold : tm.textTheme.bodySMMedium).copyWith(
            fontWeight: TmFontWeights.bold,
            color: colors.textPrimary,
          )
        : (isLarge ? tm.textTheme.bodyMedium : tm.textTheme.bodySM).copyWith(color: colors.textSecondary);

    final items = groupSameProducts ? data.groupedItems : data.items;

    return TmOrderTicket(
      color: colors.background,
      padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.sm),
      toothWidth: 10,
      header: _KitchenOrderHeader(data: data, tableStyle: tableStyle, showOrderTaker: showOrderTaker),
      items: [
        for (final item in items)
          _KitchenOrderItemRow(
            item: item,
            itemStyle: itemStyle,
            noteStyle: noteStyle,
            highlightNotes: highlightPreparationNotes,
          ),
        const TmPerforatedDivider(),
      ],
    );
  }
}

/// Encabezado de la comanda.
class _KitchenOrderHeader extends StatelessWidget {
  const new({required this.data, required this.tableStyle, required this.showOrderTaker});

  final KitchenOrderPreviewData data;
  final TextStyle tableStyle;
  final bool showOrderTaker;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'COMANDA DE COCINA',
          textAlign: TextAlign.center,
          style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xs),
        Text(
          data.tableLabel,
          textAlign: TextAlign.center,
          style: tableStyle.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'Pedido #${data.orderNumber} · ${data.time}',
          textAlign: TextAlign.center,
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        if (showOrderTaker) ...[
          const SizedBox(height: TmSpacing.xxs),
          Text(
            'Tomó: ${data.takerName}',
            textAlign: TextAlign.center,
            style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
          ),
        ],
      ],
    );
  }
}

/// Fila de un ítem de la comanda.
class _KitchenOrderItemRow extends StatelessWidget {
  const new({required this.item, required this.itemStyle, required this.noteStyle, required this.highlightNotes});

  final KitchenOrderPreviewItemData item;
  final TextStyle itemStyle;
  final TextStyle noteStyle;
  final bool highlightNotes;

  @override
  Widget build(BuildContext context) {
    final note = item.note?.trim();
    final hasNote = note != null && note.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('${item.quantity} x ${item.name}', style: itemStyle),
        if (hasNote) ...[
          const SizedBox(height: TmSpacing.xxs),
          Text(highlightNotes ? note.toUpperCase() : note, style: noteStyle),
        ],
      ],
    );
  }
}
