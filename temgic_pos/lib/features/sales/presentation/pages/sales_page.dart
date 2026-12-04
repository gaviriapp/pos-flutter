import 'package:flutter/material.dart';
import 'package:temgic_pos/features/sales/data/mock_categories.dart';
import 'package:temgic_pos/features/sales/data/mock_products.dart';
import 'package:temgic_pos/features/sales/presentation/models/sale_order_draft.dart';
import 'package:temgic_pos/features/sales/presentation/models/sales_order_type.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/category_selector.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/current_sale_cart.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/product_grid.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/sale_order_type_section.dart';
import 'package:temgic_pos/shared/models/sale_entry_data.dart';
import 'package:temgic_pos/shared/state/pos_blocking_controller.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_checkout_order_summary.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_payment_details.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_payment_method.dart';
import 'package:temgic_pos/shared/widgets/payment/pos_checkout_payment_view.dart';
import 'package:temgic_pos/shared/widgets/pos_page_layout.dart';
import 'package:temgic_pos/shared/widgets/pos_ticket_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Sales section (Vender): product grid (60%) + current sale cart (40%).
class SalesPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'sales';

  /// Creates the [SalesPage].
  const new({this.entry, super.key});

  /// Datos de entrada cuando la venta se abre desde una mesa.
  final SaleEntryData? entry;

  @override
  State<SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<SalesPage> {
  final PosBlockingController _blocking = PosBlockingController();
  final ValueNotifier<PosCheckoutOrderSummary?> _checkoutSummary = ValueNotifier(null);
  final ValueNotifier<bool> _tableLocked = ValueNotifier(false);
  final ValueNotifier<SaleOrderDraft> _orderDraft = ValueNotifier(const SaleOrderDraft(type: SalesOrderType.dineIn));
  final TextEditingController _addressController = TextEditingController();
  final ValueNotifier<String> _selectedCategory = ValueNotifier(mockCategories.first.id);
  final ValueNotifier<String> _searchQuery = ValueNotifier('');
  final ValueNotifier<int> _searchResetVersion = ValueNotifier(0);
  final ValueNotifier<Map<String, int>> _quantities = ValueNotifier(const {});

  @override
  void initState() {
    super.initState();
    _applyEntry(widget.entry);
  }

  @override
  void didUpdateWidget(covariant SalesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.entry != oldWidget.entry) {
      _applyEntry(widget.entry);
    }
  }

  @override
  void dispose() {
    _blocking.dispose();
    _checkoutSummary.dispose();
    _tableLocked.dispose();
    _orderDraft.dispose();
    _addressController.dispose();
    _selectedCategory.dispose();
    _searchQuery.dispose();
    _searchResetVersion.dispose();
    _quantities.dispose();
    super.dispose();
  }

  void _setQuantity(String id, int quantity) {
    _quantities.value = {..._quantities.value, id: quantity};
  }

  void _setOrderType(SalesOrderType type) {
    _orderDraft.value = _orderDraft.value.copyWith(type: type);
  }

  void _setTable(int? tableNumber) {
    _orderDraft.value = _orderDraft.value.copyWith(tableNumber: tableNumber);
  }

  void _setAddress(String address) {
    _orderDraft.value = _orderDraft.value.copyWith(address: address);
  }

  void _selectCategory(String categoryId) {
    _selectedCategory.value = categoryId;
    _clearSearch();
  }

  void _clearSearch() {
    _searchQuery.value = '';
    _searchResetVersion.value++;
  }

  List<MockProduct> _filterProducts(String categoryId, String query) {
    final normalizedQuery = _normalize(query.trim());

    if (normalizedQuery.isNotEmpty) {
      return mockProducts.where((product) => _normalize(product.name).contains(normalizedQuery)).toList();
    }

    if (categoryId == mockCategories.first.id) {
      return mockProducts;
    }

    return mockProducts.where((product) => product.categoryId == categoryId).toList();
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ü', 'u')
        .replaceAll('ñ', 'n');
  }

  void _applyEntry(SaleEntryData? entry) {
    if (entry == null) {
      return;
    }

    _startNewSale();
    _tableLocked.value = true;
    _orderDraft.value = _orderDraft.value.copyWith(tableNumber: entry.tableNumber);
    _quantities.value = {...entry.quantities};
  }

  void _startNewSale() {
    _tableLocked.value = false;
    _checkoutSummary.value = null;
    _blocking.unblock();
    _addressController.clear();
    _selectedCategory.value = mockCategories.first.id;
    _clearSearch();
    _orderDraft.value = const SaleOrderDraft(type: SalesOrderType.dineIn);
    _quantities.value = const {};
  }

  void _openCheckout() {
    _checkoutSummary.value = _buildCheckoutSummary();
    _blocking.block();
  }

  void _backToSale() {
    _checkoutSummary.value = null;
    _blocking.unblock();
  }

  void _confirmPayment(PosPaymentDetails details) {
    if (!mounted) {
      return;
    }

    _startNewSale();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cobro confirmado: ${details.method.label}')));
  }

  PosCheckoutOrderSummary _buildCheckoutSummary() {
    final quantities = _quantities.value;
    var productCount = 0;
    var productsTotal = 0;

    for (final product in mockProducts) {
      final quantity = quantities[product.id] ?? 0;
      if (quantity == 0) {
        continue;
      }
      productCount += quantity;
      productsTotal += product.price.toInt() * quantity;
    }

    const packagingTotal = 2000;
    final orderType = _orderDraft.value.type;
    final deliveryTotal = orderType == SalesOrderType.delivery ? 2000 : 0;

    return PosCheckoutOrderSummary(
      productCount: productCount,
      orderTypeLabel: switch (orderType) {
        SalesOrderType.dineIn => 'En el local',
        SalesOrderType.takeaway => 'Para llevar',
        SalesOrderType.delivery => 'A domicilio',
      },
      productsTotal: productsTotal,
      packagingTotal: packagingTotal,
      deliveryTotal: deliveryTotal,
      total: productsTotal + packagingTotal + deliveryTotal,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PosPageLayout(
      blocking: _blocking,
      main: ValueListenableBuilder<String>(
        valueListenable: _selectedCategory,
        builder: (context, selectedCategory, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueListenableBuilder<int>(
                valueListenable: _searchResetVersion,
                builder: (context, resetVersion, _) => TmSearchBar(
                  key: ValueKey(resetVersion),
                  hint: 'Buscar productos...',
                  debounce: const Duration(milliseconds: 150),
                  onQueryChanged: (query) => _searchQuery.value = query,
                ),
              ),
              const SizedBox(height: TmSpacing.md),
              CategorySelector(categories: mockCategories, selectedId: selectedCategory, onSelected: _selectCategory),
              const SizedBox(height: TmSpacing.md),
              Expanded(
                child: ValueListenableBuilder<String>(
                  valueListenable: _searchQuery,
                  builder: (context, query, _) {
                    final products = _filterProducts(selectedCategory, query);

                    return ValueListenableBuilder<Map<String, int>>(
                      valueListenable: _quantities,
                      builder: (context, quantities, _) =>
                          ProductGrid(products: products, quantities: quantities, onQuantityChanged: _setQuantity),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      ticket: ValueListenableBuilder<PosCheckoutOrderSummary?>(
        valueListenable: _checkoutSummary,
        builder: (context, checkoutSummary, _) {
          if (checkoutSummary != null) {
            return PosCheckoutPaymentView(
              orderSummary: checkoutSummary,
              paymentMethods: PosPaymentMethod.values,
              onBack: _backToSale,
              onConfirmPayment: _confirmPayment,
            );
          }

          return PosTicketPanel(
            title: 'Venta actual',
            belowTitle: ValueListenableBuilder<SaleOrderDraft>(
              valueListenable: _orderDraft,
              builder: (context, draft, _) => ValueListenableBuilder<bool>(
                valueListenable: _tableLocked,
                builder: (context, tableLocked, _) => SaleOrderTypeSection(
                  draft: draft,
                  tableLocked: tableLocked,
                  addressController: _addressController,
                  onTypeChanged: _setOrderType,
                  onTableChanged: _setTable,
                  onAddressChanged: _setAddress,
                ),
              ),
            ),
            primaryAction: PosTicketAction(label: 'Cobrar', onPressed: _openCheckout),
            outlineAction: PosTicketAction(label: 'Nueva venta', onPressed: _startNewSale),
            child: ValueListenableBuilder<Map<String, int>>(
              valueListenable: _quantities,
              builder: (context, quantities, _) =>
                  CurrentSaleCart(quantities: quantities, onQuantityChanged: _setQuantity),
            ),
          );
        },
      ),
    );
  }
}
