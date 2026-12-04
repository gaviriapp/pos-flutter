import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/top_products/top_product_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/top_products/top_products_footer.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla del reporte de productos más vendidos.
class TopProductsTable extends StatelessWidget {
  /// Crea la tabla.
  const new({
    required this.products,
    required this.showing,
    required this.total,
    required this.page,
    required this.totalPages,
    required this.pageSize,
    required this.onViewSales,
    required this.onPageChanged,
    required this.onPageSizeChanged,
    super.key,
  });

  /// Productos de la página actual.
  final List<TopProductData> products;

  /// Resultados visibles.
  final int showing;

  /// Total de resultados.
  final int total;

  /// Página actual.
  final int page;

  /// Total de páginas.
  final int totalPages;

  /// Filas por página.
  final int pageSize;

  /// Callback al abrir las ventas del producto.
  final ValueChanged<TopProductData> onViewSales;

  /// Callback al cambiar de página.
  final ValueChanged<int> onPageChanged;

  /// Callback al cambiar el tamaño de página.
  final ValueChanged<int?> onPageSizeChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final startRank = (page - 1) * pageSize + 1;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TmTable(
                    columns: const [
                      TmTableColumn(label: '#'),
                      TmTableColumn(label: 'Producto o combo', flex: 4),
                      TmTableColumn(label: 'Categoría', flex: 2),
                      TmTableColumn(label: 'Cantidad vendida', flex: 2, alignment: Alignment.centerRight),
                      TmTableColumn(label: 'Total vendido', flex: 2, alignment: Alignment.centerRight),
                      TmTableColumn(label: '', flex: 2, alignment: Alignment.centerRight),
                    ],
                    rows: [
                      for (final (index, product) in products.indexed)
                        TmTableRow(
                          cells: [
                            Text(
                              '${startRank + index}',
                              style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  product.name,
                                  style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                                ),
                                if (product.isCombo) ...[
                                  const SizedBox(height: TmSpacing.xxs),
                                  Text('Combo', style: tm.textTheme.label.copyWith(color: colors.textSecondary)),
                                ],
                              ],
                            ),
                            Text(
                              product.categoryName ?? '—',
                              style: tm.textTheme.bodySM.copyWith(
                                color: product.categoryName == null ? colors.textSecondary : colors.textPrimary,
                              ),
                            ),
                            Text(
                              '${product.quantitySold}',
                              style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                            ),
                            Text(
                              product.totalSold.toCurrency(),
                              style: tm.textTheme.bodySMMedium.copyWith(
                                fontWeight: TmFontWeights.bold,
                                color: colors.primary,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => onViewSales(product),
                                style: TextButton.styleFrom(
                                  foregroundColor: colors.primary,
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  'Ver ventas',
                                  style: tm.textTheme.bodySM.copyWith(
                                    color: colors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: TmSpacing.sm),
                  Text(
                    'Los combos se cuentan como una unidad; sus componentes no se suman por separado.',
                    style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: TmSpacing.md),
          TopProductsFooter(
            showing: showing,
            total: total,
            page: page,
            totalPages: totalPages,
            pageSize: pageSize,
            onPageChanged: onPageChanged,
            onPageSizeChanged: onPageSizeChanged,
          ),
        ],
      ),
    );
  }
}
