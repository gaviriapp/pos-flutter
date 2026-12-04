import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/combos/domain/entities/combo.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla paginada de combos.
class CombosTable extends StatelessWidget {
  /// Crea la tabla.
  const new({
    required this.combos,
    required this.productNames,
    required this.page,
    required this.totalPages,
    required this.onPageChanged,
    required this.onEditCombo,
    super.key,
  });

  /// Combos de la página actual.
  final List<Combo> combos;

  /// Nombres de productos por id.
  final Map<String, String> productNames;

  /// Página actual.
  final int page;

  /// Total de páginas.
  final int totalPages;

  /// Callback al cambiar de página.
  final ValueChanged<int> onPageChanged;

  /// Callback al editar un combo.
  final ValueChanged<String> onEditCombo;

  @override
  Widget build(BuildContext context) {
    if (combos.isEmpty) {
      return const Center(
        child: TmEmptyState(
          icon: Icons.lunch_dining_outlined,
          title: 'Sin combos',
          description: 'No encontramos combos con esos filtros.',
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: TmTable(
              columns: const [
                TmTableColumn(label: 'Combo', flex: 3),
                TmTableColumn(label: 'Productos incluidos', flex: 5),
                TmTableColumn(label: 'Precio', flex: 2, alignment: Alignment.centerRight),
                TmTableColumn(label: 'Estado', flex: 2, alignment: Alignment.center),
                TmTableColumn(label: 'Editar', flex: 2, alignment: Alignment.center),
              ],
              striped: true,
              rows: [
                for (final combo in combos)
                  TmTableRow(
                    cells: [
                      _ComboName(name: combo.name),
                      _IncludedProducts(combo: combo, productNames: productNames),
                      _ComboPrice(price: combo.price),
                      _ComboStatus(active: combo.active),
                      TmButton(
                        label: 'Editar',
                        size: TmButtonSize.small,
                        borderRadius: TmRadius.full,
                        onPressed: () => onEditCombo(combo.id),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: TmSpacing.md),
        Center(
          child: TmPagination(page: page, totalPages: totalPages, onPageChanged: onPageChanged),
        ),
      ],
    );
  }
}

/// Nombre del combo en la tabla.
class _ComboName extends StatelessWidget {
  const new({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textPrimary),
    );
  }
}

/// Lista de productos incluidos en el combo.
class _IncludedProducts extends StatelessWidget {
  const new({required this.combo, required this.productNames});

  final Combo combo;
  final Map<String, String> productNames;

  String get _label {
    return combo.items
        .map((item) => '${productNames[item.productId] ?? 'Producto no disponible'} x${item.quantity}')
        .join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final label = _label;

    return Tooltip(
      message: label,
      child: Text(
        label,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
      ),
    );
  }
}

/// Precio del combo en la tabla.
class _ComboPrice extends StatelessWidget {
  const new({required this.price});

  final int price;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(price.toCurrency(), style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.primary));
  }
}

/// Estado del combo en la tabla.
class _ComboStatus extends StatelessWidget {
  const new({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return TmBadge(
      label: active ? 'Activo' : 'Inactivo',
      variant: active ? TmBadgeVariant.success : TmBadgeVariant.neutral,
      style: TmBadgeStyle.soft,
    );
  }
}
