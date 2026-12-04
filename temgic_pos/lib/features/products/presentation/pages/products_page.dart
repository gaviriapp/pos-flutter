import 'package:flutter/material.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/features/products/presentation/widgets/product_filters.dart';
import 'package:temgic_pos/features/products/presentation/widgets/product_form_dialog.dart';
import 'package:temgic_pos/features/products/presentation/widgets/products_table.dart';
import 'package:temgic_pos/shared/utils/text_normalizer.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pantalla de gestión de productos del catálogo.
class ProductsPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'products';

  /// Creates the [ProductsPage].
  const new({required this.products, required this.categories, super.key});

  /// Productos iniciales.
  final List<Product> products;

  /// Categorías disponibles.
  final List<ProductCategory> categories;

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  static const int _pageSize = 5;

  late List<Product> _products;
  String _searchQuery = '';
  int _categoryFilterId = 0;
  int _statusFilterId = 0;
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _products = [...widget.products];
  }

  String? get _selectedCategoryId {
    if (_categoryFilterId == 0) {
      return null;
    }
    final index = _categoryFilterId - 1;
    if (index < 0 || index >= widget.categories.length) {
      return null;
    }
    return widget.categories[index].id;
  }

  List<Product> get _filteredProducts {
    final query = normalizeSearchText(_searchQuery.trim());
    final categoryId = _selectedCategoryId;

    return _products.where((product) {
      final matchesCategory = categoryId == null || product.categoryId == categoryId;
      final matchesStatus = _statusFilterId == 0 || (_statusFilterId == 1 ? product.active : !product.active);
      final matchesQuery = query.isEmpty || normalizeSearchText(product.name).contains(query);
      return matchesCategory && matchesStatus && matchesQuery;
    }).toList();
  }

  Map<String, String> get _categoryNames => {for (final category in widget.categories) category.id: category.name};

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _currentPage = 1;
    });
  }

  void _onCategoryChanged(int? categoryFilterId) {
    setState(() {
      _categoryFilterId = categoryFilterId ?? 0;
      _currentPage = 1;
    });
  }

  void _onStatusChanged(int? statusFilterId) {
    setState(() {
      _statusFilterId = statusFilterId ?? 0;
      _currentPage = 1;
    });
  }

  Future<void> _openCreateProduct() async {
    final params = await ProductFormDialog.show(context, categories: widget.categories);
    if (params == null || !mounted) {
      return;
    }

    setState(() {
      _products = [
        ..._products,
        Product(
          id: 'prod_${DateTime.now().microsecondsSinceEpoch}',
          name: params.name,
          price: params.price,
          categoryId: params.categoryId,
          description: params.description,
          active: params.active,
        ),
      ];
      _currentPage = 1;
    });
  }

  Future<void> _openEditProduct(String productId) async {
    Product? product;
    for (final item in _products) {
      if (item.id == productId) {
        product = item;
        break;
      }
    }
    if (product == null) {
      return;
    }

    final params = await ProductFormDialog.show(context, categories: widget.categories, product: product);
    if (params == null || !mounted) {
      return;
    }

    setState(() {
      _products = [
        for (final item in _products)
          if (item.id == productId)
            item.copyWith(
              name: params.name,
              categoryId: params.categoryId,
              price: params.price,
              description: params.description,
              active: params.active,
            )
          else
            item,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = _filteredProducts;
    final totalPages = filteredProducts.isEmpty ? 1 : ((filteredProducts.length + _pageSize - 1) ~/ _pageSize);
    final currentPage = _currentPage < 1 ? 1 : (_currentPage > totalPages ? totalPages : _currentPage);
    final start = (currentPage - 1) * _pageSize;
    final pageProducts = filteredProducts.skip(start).take(_pageSize).toList();

    return SettingsPageLayout(
      title: 'Productos',
      description: 'Administra los productos de tu carta.',
      trailing: TmButton(label: 'Agregar producto', prefixIcon: const Icon(Icons.add), onPressed: _openCreateProduct),
      child: ContentPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProductFilters(
              categories: widget.categories,
              selectedCategoryFilterId: _categoryFilterId,
              selectedStatusFilterId: _statusFilterId,
              onSearchChanged: _onSearchChanged,
              onCategoryChanged: _onCategoryChanged,
              onStatusChanged: _onStatusChanged,
            ),
            const SizedBox(height: TmSpacing.md),
            Expanded(
              child: ProductsTable(
                products: pageProducts,
                categoryNames: _categoryNames,
                page: currentPage,
                totalPages: totalPages,
                onPageChanged: (page) => setState(() => _currentPage = page),
                onEditProduct: _openEditProduct,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
