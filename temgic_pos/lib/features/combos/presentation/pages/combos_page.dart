import 'package:flutter/material.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/combos/domain/entities/combo.dart';
import 'package:temgic_pos/features/combos/presentation/widgets/combo_filters.dart';
import 'package:temgic_pos/features/combos/presentation/widgets/combo_form_dialog.dart';
import 'package:temgic_pos/features/combos/presentation/widgets/combos_table.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/shared/utils/text_normalizer.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pantalla de gestión de combos del menú.
class CombosPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'combos';

  /// Creates the [CombosPage].
  const new({required this.combos, required this.products, required this.categories, super.key});

  /// Combos iniciales.
  final List<Combo> combos;

  /// Productos disponibles para componer combos.
  final List<Product> products;

  /// Categorías del catálogo.
  final List<ProductCategory> categories;

  @override
  State<CombosPage> createState() => _CombosPageState();
}

class _CombosPageState extends State<CombosPage> {
  static const int _pageSize = 5;

  late List<Combo> _combos;
  late final Map<String, Product> _productsById;
  late final Map<String, String> _productNames;
  String _searchQuery = '';
  int _statusFilterId = 0;
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _combos = [...widget.combos];
    _productsById = {for (final product in widget.products) product.id: product};
    _productNames = {for (final product in widget.products) product.id: product.name};
  }

  List<Combo> get _filteredCombos {
    final query = normalizeSearchText(_searchQuery.trim());

    return _combos.where((combo) {
      final matchesStatus = _statusFilterId == 0 || (_statusFilterId == 1 ? combo.active : !combo.active);
      if (!matchesStatus) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      if (normalizeSearchText(combo.name).contains(query)) {
        return true;
      }

      return combo.items.any((item) {
        final product = _productsById[item.productId];
        return product != null && normalizeSearchText(product.name).contains(query);
      });
    }).toList();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _currentPage = 1;
    });
  }

  void _onStatusChanged(int? statusFilterId) {
    setState(() {
      _statusFilterId = statusFilterId ?? 0;
      _currentPage = 1;
    });
  }

  Future<void> _openCreateCombo() async {
    final params = await ComboFormDialog.show(context, products: widget.products, categories: widget.categories);
    if (params == null || !mounted) {
      return;
    }

    setState(() {
      _combos = [
        Combo(
          id: 'combo_${DateTime.now().microsecondsSinceEpoch}',
          name: params.name,
          price: params.price,
          active: params.active,
          items: params.items,
        ),
        ..._combos,
      ];
      _currentPage = 1;
    });
  }

  Future<void> _openEditCombo(String comboId) async {
    Combo? combo;
    for (final item in _combos) {
      if (item.id == comboId) {
        combo = item;
        break;
      }
    }
    if (combo == null) {
      return;
    }

    final params = await ComboFormDialog.show(
      context,
      products: widget.products,
      categories: widget.categories,
      combo: combo,
    );
    if (params == null || !mounted) {
      return;
    }

    setState(() {
      _combos = [
        for (final item in _combos)
          if (item.id == comboId)
            item.copyWith(name: params.name, price: params.price, active: params.active, items: params.items)
          else
            item,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredCombos = _filteredCombos;
    final totalPages = filteredCombos.isEmpty ? 1 : ((filteredCombos.length + _pageSize - 1) ~/ _pageSize);
    final currentPage = _currentPage < 1 ? 1 : (_currentPage > totalPages ? totalPages : _currentPage);
    final start = (currentPage - 1) * _pageSize;
    final pageCombos = filteredCombos.skip(start).take(_pageSize).toList();

    return ColoredBox(
      color: AppTheme.pageBackground,
      child: SettingsPageLayout(
        title: 'Combos',
        description: 'Agrupa productos y define un precio para cada combo.',
        trailing: TmButton(label: 'Crear combo', prefixIcon: const Icon(Icons.add), onPressed: _openCreateCombo),
        child: ContentPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ComboFilters(
                selectedStatusFilterId: _statusFilterId,
                onSearchChanged: _onSearchChanged,
                onStatusChanged: _onStatusChanged,
              ),
              const SizedBox(height: TmSpacing.md),
              Expanded(
                child: CombosTable(
                  combos: pageCombos,
                  productNames: _productNames,
                  page: currentPage,
                  totalPages: totalPages,
                  onPageChanged: (page) => setState(() => _currentPage = page),
                  onEditCombo: _openEditCombo,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
