import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sale_detail_panel.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_transactions_filters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_transactions_summary.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_transactions_table.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista de detalle y filtros de transacciones.
class SalesTransactionsView extends StatelessWidget {
  /// Crea la vista.
  const new({
    required this.transactions,
    required this.summary,
    required this.selectedTransaction,
    required this.selectedDetail,
    required this.page,
    required this.totalPages,
    required this.searchResetToken,
    required this.paymentMethodFilterId,
    required this.orderTypeFilterId,
    required this.documentStatusFilterId,
    required this.activeDayLabel,
    required this.onQueryChanged,
    required this.onPaymentMethodChanged,
    required this.onOrderTypeChanged,
    required this.onDocumentStatusChanged,
    required this.onClearFilters,
    required this.onSelectSale,
    required this.onPageChanged,
    required this.onDownloadPdf,
    required this.onResend,
    super.key,
  });

  /// Transacciones de la página actual.
  final List<SalesTransactionData> transactions;

  /// Resumen del listado.
  final SalesTransactionsSummaryData summary;

  /// Transacción seleccionada.
  final SalesTransactionData? selectedTransaction;

  /// Detalle de la transacción seleccionada.
  final SalesSaleDetailData? selectedDetail;

  /// Página actual.
  final int page;

  /// Total de páginas.
  final int totalPages;

  /// Token para reiniciar el buscador.
  final int searchResetToken;

  /// Filtro de método de pago.
  final int paymentMethodFilterId;

  /// Filtro de tipo de pedido.
  final int orderTypeFilterId;

  /// Filtro de estado del documento.
  final int documentStatusFilterId;

  /// Etiqueta del día activo.
  final String? activeDayLabel;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el método de pago.
  final ValueChanged<int?> onPaymentMethodChanged;

  /// Callback al cambiar el tipo de pedido.
  final ValueChanged<int?> onOrderTypeChanged;

  /// Callback al cambiar el estado del documento.
  final ValueChanged<int?> onDocumentStatusChanged;

  /// Callback para limpiar los filtros.
  final VoidCallback onClearFilters;

  /// Callback al seleccionar una venta.
  final ValueChanged<SalesTransactionData> onSelectSale;

  /// Callback al cambiar de página.
  final ValueChanged<int> onPageChanged;

  /// Callback para descargar el PDF.
  final VoidCallback onDownloadPdf;

  /// Callback para reenviar la factura.
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SalesTransactionsFilters(
          searchResetToken: searchResetToken,
          paymentMethodFilterId: paymentMethodFilterId,
          orderTypeFilterId: orderTypeFilterId,
          documentStatusFilterId: documentStatusFilterId,
          onQueryChanged: onQueryChanged,
          onPaymentMethodChanged: onPaymentMethodChanged,
          onOrderTypeChanged: onOrderTypeChanged,
          onDocumentStatusChanged: onDocumentStatusChanged,
          onClear: onClearFilters,
        ),
        const SizedBox(height: TmSpacing.md),
        SalesTransactionsSummary(summary: summary, activeDayLabel: activeDayLabel),
        const SizedBox(height: TmSpacing.md),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SalesTransactionsTable(
                  transactions: transactions,
                  selectedTransaction: selectedTransaction,
                  onSelectSale: onSelectSale,
                  page: page,
                  totalPages: totalPages,
                  onPageChanged: onPageChanged,
                ),
              ),
              const SizedBox(width: TmSpacing.md),
              SizedBox(
                width: 420,
                child: SaleDetailPanel(
                  transaction: selectedTransaction,
                  detail: selectedDetail,
                  onDownloadPdf: onDownloadPdf,
                  onResend: onResend,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
