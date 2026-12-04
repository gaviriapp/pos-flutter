import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/top_products/mock_top_products_data.dart';
import 'package:temgic_pos/features/reports/presentation/models/top_products/top_product_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/top_products/top_products_filters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/top_products/top_products_metrics.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/top_products/top_products_table.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Reporte de productos más vendidos.
class TopProductsPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'topProducts';

  /// Creates the [TopProductsPage].
  const new({super.key});

  @override
  State<TopProductsPage> createState() => _TopProductsPageState();
}

class _TopProductsPageState extends State<TopProductsPage> {
  static const int _defaultPageSize = 10;

  DateTimeRange _dateRange = DateTimeRange(start: DateTime(2026, 10, 23), end: DateTime(2026, 10, 29));
  String _query = '';
  int _categoryFilterId = 0;
  int _typeFilterId = 0;
  int _sortId = 1;
  int _page = 1;
  int _pageSize = _defaultPageSize;
  int _searchResetToken = 0;

  List<TopProductData> get _filteredProducts {
    final query = _query.trim().toLowerCase();
    final category = _categoryFilterId == 0 ? null : mockTopProductCategories[_categoryFilterId - 1];
    final filtered = mockTopProducts.where((product) {
      final matchesQuery = query.isEmpty || product.name.toLowerCase().contains(query);
      final matchesCategory = category == null || product.categoryName == category;
      final matchesType = switch (_typeFilterId) {
        1 => product.type == TopProductType.product,
        2 => product.type == TopProductType.combo,
        _ => true,
      };
      return matchesQuery && matchesCategory && matchesType;
    }).toList();

    return filtered..sort(switch (_sortId) {
      2 => (a, b) => b.totalSold.compareTo(a.totalSold),
      3 => (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      _ => (a, b) => b.quantitySold.compareTo(a.quantitySold),
    });
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      _page = 1;
    });
  }

  void _onCategoryChanged(int? id) {
    setState(() {
      _categoryFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _onTypeChanged(int? id) {
    setState(() {
      _typeFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _onSortChanged(int? id) {
    setState(() {
      _sortId = id ?? 1;
      _page = 1;
    });
  }

  void _clearFilters() {
    setState(() {
      _query = '';
      _categoryFilterId = 0;
      _typeFilterId = 0;
      _sortId = 1;
      _page = 1;
      _searchResetToken++;
    });
  }

  void _onPageSizeChanged(int? pageSize) {
    if (pageSize == null) {
      return;
    }
    setState(() {
      _pageSize = pageSize;
      _page = 1;
    });
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;
    final totalPages = filtered.isEmpty ? 1 : ((filtered.length + _pageSize - 1) ~/ _pageSize);
    final currentPage = _page < 1 ? 1 : (_page > totalPages ? totalPages : _page);
    final start = (currentPage - 1) * _pageSize;
    final pageProducts = filtered.skip(start).take(_pageSize).toList();
    final summary = TopProductsSummaryData(
      resultCount: filtered.length,
      totalUnits: filtered.fold(0, (sum, product) => sum + product.quantitySold),
    );

    return SettingsPageLayout(
      title: 'Productos más vendidos',
      description: 'Consulta qué productos y combos se venden más.',
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 300,
            child: TmDateRangePicker(
              value: _dateRange,
              onChanged: (range) {
                if (range != null) {
                  setState(() => _dateRange = range);
                }
              },
              hint: 'Selecciona un rango',
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          TmButton(
            label: 'Exportar',
            prefixIcon: const Icon(Icons.download_outlined),
            onPressed: () => _showPendingAction('Exportar'),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TopProductsFilters(
            searchResetToken: _searchResetToken,
            categoryFilterId: _categoryFilterId,
            typeFilterId: _typeFilterId,
            sortId: _sortId,
            categories: mockTopProductCategories,
            onQueryChanged: _onQueryChanged,
            onCategoryChanged: _onCategoryChanged,
            onTypeChanged: _onTypeChanged,
            onSortChanged: _onSortChanged,
            onClear: _clearFilters,
          ),
          const SizedBox(height: TmSpacing.md),
          TopProductsMetrics(summary: summary),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: TopProductsTable(
              products: pageProducts,
              showing: pageProducts.length,
              total: filtered.length,
              page: currentPage,
              totalPages: totalPages,
              pageSize: _pageSize,
              onViewSales: (product) => _showPendingAction('Ver ventas de ${product.name}'),
              onPageChanged: (page) => setState(() => _page = page),
              onPageSizeChanged: _onPageSizeChanged,
            ),
          ),
        ],
      ),
    );
  }
}
