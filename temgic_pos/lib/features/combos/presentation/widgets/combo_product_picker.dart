import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/shared/utils/text_normalizer.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Buscador para agregar productos al combo.
class ComboProductPicker extends StatefulWidget {
  /// Crea el buscador.
  const new({
    required this.products,
    required this.categoryNames,
    required this.excludedProductIds,
    required this.onAdd,
    super.key,
  });

  /// Productos disponibles.
  final List<Product> products;

  /// Nombres de categorías por id.
  final Map<String, String> categoryNames;

  /// Productos que ya están incluidos en el combo.
  final Set<String> excludedProductIds;

  /// Callback al agregar un producto.
  final ValueChanged<Product> onAdd;

  @override
  State<ComboProductPicker> createState() => _ComboProductPickerState();
}

class _ComboProductPickerState extends State<ComboProductPicker> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  Product? _selectedProduct;

  @override
  void didUpdateWidget(covariant ComboProductPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    final selected = _selectedProduct;
    if (selected != null && widget.excludedProductIds.contains(selected.id)) {
      _selectedProduct = null;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Product> get _results {
    final normalized = normalizeSearchText(_query.trim());
    if (normalized.isEmpty) {
      return const [];
    }

    return widget.products
        .where(
          (product) =>
              product.active &&
              !widget.excludedProductIds.contains(product.id) &&
              normalizeSearchText(product.name).contains(normalized),
        )
        .toList();
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      final selected = _selectedProduct;
      if (selected != null && !_results.any((product) => product.id == selected.id)) {
        _selectedProduct = null;
      }
    });
  }

  void _onClear() {
    _controller.clear();
    setState(() {
      _query = '';
      _selectedProduct = null;
    });
  }

  void _addSelected() {
    final product = _selectedProduct;
    if (product == null) {
      return;
    }

    widget.onAdd(product);
    _controller.clear();
    setState(() {
      _query = '';
      _selectedProduct = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final results = _results;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TmSearchInput(
                controller: _controller,
                hintText: 'Busca un producto y agrégalo al combo.',
                onChanged: _onQueryChanged,
                onClear: _onClear,
              ),
            ),
            const SizedBox(width: TmSpacing.sm),
            TmButton(label: '+ Agregar', width: 160, onPressed: _selectedProduct == null ? null : _addSelected),
          ],
        ),
        if (results.isNotEmpty) ...[
          const SizedBox(height: TmSpacing.xs),
          Material(
            color: colors.background,
            borderRadius: BorderRadius.circular(TmRadius.md),
            clipBehavior: Clip.antiAlias,
            child: Container(
              constraints: const BoxConstraints(maxHeight: 200),
              decoration: BoxDecoration(
                border: Border.all(color: colors.border),
                borderRadius: BorderRadius.circular(TmRadius.md),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final product = results[index];
                  final selected = product.id == _selectedProduct?.id;

                  return Material(
                    color: selected ? colors.primarySubtle : Colors.transparent,
                    child: InkWell(
                      onTap: () => setState(() => _selectedProduct = product),
                      child: _ProductOption(
                        product: product,
                        categoryName: widget.categoryNames[product.categoryId] ?? 'Sin categoría',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Opción de producto en la búsqueda.
class _ProductOption extends StatelessWidget {
  const new({required this.product, required this.categoryName});

  final Product product;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                ),
                Text(categoryName, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.sm),
          Text(product.price.toCurrency(), style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary)),
        ],
      ),
    );
  }
}
