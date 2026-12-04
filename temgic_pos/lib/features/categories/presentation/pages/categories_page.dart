import 'package:flutter/material.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/categories/presentation/widgets/categories_panel.dart';
import 'package:temgic_pos/features/categories/presentation/widgets/category_form_dialog.dart';
import 'package:temgic_pos/features/categories/presentation/widgets/category_products_panel.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/shared/utils/text_normalizer.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pantalla de gestión de categorías del catálogo.
class CategoriesPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'categories';

  /// Creates the [CategoriesPage].
  const new({required this.categories, required this.products, super.key});

  /// Categorías iniciales.
  final List<ProductCategory> categories;

  /// Productos del catálogo.
  final List<Product> products;

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  late List<ProductCategory> _categories;
  String? _selectedCategoryId;
  String _categoryQuery = '';
  String _productQuery = '';

  @override
  void initState() {
    super.initState();
    _categories = [...widget.categories];
    _selectedCategoryId = _categories.isEmpty ? null : _categories.first.id;
  }

  bool get _isAllCategories => _selectedCategoryId == null;

  ProductCategory? get _selectedCategory {
    final selectedId = _selectedCategoryId;
    if (selectedId == null) {
      return null;
    }
    for (final category in _categories) {
      if (category.id == selectedId) {
        return category;
      }
    }
    return null;
  }

  List<Product> get _allProducts {
    final query = normalizeSearchText(_productQuery.trim());
    return widget.products
        .where((product) => query.isEmpty || normalizeSearchText(product.name).contains(query))
        .toList();
  }

  List<ProductCategory> get _filteredCategories {
    final query = normalizeSearchText(_categoryQuery.trim());
    if (query.isEmpty) {
      return _categories;
    }
    return _categories.where((category) => normalizeSearchText(category.name).contains(query)).toList();
  }

  List<Product> _productsFor(ProductCategory? category) {
    if (category == null) {
      return const [];
    }

    final query = normalizeSearchText(_productQuery.trim());
    return widget.products
        .where((product) => product.categoryId == category.id)
        .where((product) => query.isEmpty || normalizeSearchText(product.name).contains(query))
        .toList();
  }

  int _productCountFor(String categoryId) {
    return widget.products.where((product) => product.categoryId == categoryId).length;
  }

  Future<void> _openCreateModal() async {
    final params = await CategoryFormDialog.show(context);
    if (params == null || !mounted) {
      return;
    }

    setState(() {
      final category = ProductCategory(
        id: 'cat_${DateTime.now().microsecondsSinceEpoch}',
        name: params.name,
        active: params.active,
      );
      _categories = [..._categories, category];
      _selectedCategoryId = category.id;
    });
  }

  Future<void> _openEditModal() async {
    final category = _selectedCategory;
    if (category == null) {
      return;
    }

    final params = await CategoryFormDialog.show(context, category: category);
    if (params == null || !mounted) {
      return;
    }

    setState(() {
      _categories = [
        for (final item in _categories)
          if (item.id == category.id) item.copyWith(name: params.name, active: params.active) else item,
      ];
    });
  }

  void _selectCategory(String categoryId) {
    setState(() {
      _selectedCategoryId = categoryId;
    });
  }

  void _selectAllCategories() {
    setState(() {
      _selectedCategoryId = null;
    });
  }

  void _onAddProduct() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('La creación de productos estará disponible en Productos.')));
  }

  @override
  Widget build(BuildContext context) {
    final isAllCategories = _isAllCategories;
    final selectedCategory = _selectedCategory;
    final products = isAllCategories ? _allProducts : _productsFor(selectedCategory);
    final productCount = isAllCategories
        ? widget.products.length
        : selectedCategory == null
        ? 0
        : _productCountFor(selectedCategory.id);

    return SettingsPageLayout(
      title: 'Categorías',
      description: 'Organiza tu carta y consulta los productos de cada categoría.',
      trailing: TmButton(label: 'Crear categoría', prefixIcon: const Icon(Icons.add), onPressed: _openCreateModal),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 360,
            child: CategoriesPanel(
              categories: _filteredCategories,
              selectedCategoryId: selectedCategory?.id,
              allSelected: isAllCategories,
              allProductCount: widget.products.length,
              productCountFor: _productCountFor,
              onSelectCategory: _selectCategory,
              onSelectAll: _selectAllCategories,
              onQueryChanged: (query) => setState(() => _categoryQuery = query),
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          Expanded(
            child: CategoryProductsPanel(
              isAllCategories: isAllCategories,
              category: selectedCategory,
              products: products,
              productCount: productCount,
              onQueryChanged: (query) => setState(() => _productQuery = query),
              onEditCategory: isAllCategories || selectedCategory == null ? null : _openEditModal,
              onAddProduct: _onAddProduct,
            ),
          ),
        ],
      ),
    );
  }
}
