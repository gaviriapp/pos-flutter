import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/mock_sales_report_data.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_alert_banner.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_report_dashboard_view.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_transactions_view.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Reporte de ventas.
class SalesReportPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'salesReport';

  /// Creates the [SalesReportPage].
  const new({super.key});

  @override
  State<SalesReportPage> createState() => _SalesReportPageState();
}

enum _SalesReportView { summary, transactions }

class _SalesReportPageState extends State<SalesReportPage> {
  static const int _pageSize = 6;

  _SalesReportView _view = _SalesReportView.summary;
  SalesPeriodPreset _period = SalesPeriodPreset.lastSevenDays;
  DateTimeRange _dateRange = DateTimeRange(start: mockReportStartDate, end: mockReportEndDate);
  SalesTransactionData? _selectedTransaction = mockSalesTransactions.first;
  DateTime? _dayFilter;
  String _query = '';
  int _paymentMethodFilterId = 0;
  int _orderTypeFilterId = 0;
  int _documentStatusFilterId = 0;
  int _page = 1;
  int _searchResetToken = 0;

  List<SalesTransactionData> get _filteredTransactions {
    final query = _query.trim().toLowerCase();
    return mockSalesTransactions.where((transaction) {
      final matchesQuery =
          query.isEmpty ||
          transaction.number.toLowerCase().contains(query) ||
          transaction.invoiceNumber.toLowerCase().contains(query) ||
          transaction.orderLabel.toLowerCase().contains(query) ||
          transaction.paymentMethod.label.toLowerCase().contains(query) ||
          transaction.documentStatus.label.toLowerCase().contains(query);
      final matchesPayment =
          _paymentMethodFilterId == 0 ||
          (_paymentMethodFilterId == 1 && transaction.paymentMethod == SalesPaymentMethod.cash) ||
          (_paymentMethodFilterId == 2 && transaction.paymentMethod == SalesPaymentMethod.transfer);
      final matchesOrder =
          _orderTypeFilterId == 0 ||
          (_orderTypeFilterId == 1 && transaction.orderType == SalesOrderType.dineIn) ||
          (_orderTypeFilterId == 2 && transaction.orderType == SalesOrderType.takeaway) ||
          (_orderTypeFilterId == 3 && transaction.orderType == SalesOrderType.delivery);
      final matchesStatus =
          _documentStatusFilterId == 0 ||
          (_documentStatusFilterId == 1 && transaction.documentStatus == SalesDocumentStatus.issued) ||
          (_documentStatusFilterId == 2 && transaction.documentStatus == SalesDocumentStatus.pending) ||
          (_documentStatusFilterId == 3 && transaction.documentStatus == SalesDocumentStatus.error);
      final matchesDay = _dayFilter == null || isSameReportDay(transaction.dateTime, _dayFilter!);
      return matchesQuery && matchesPayment && matchesOrder && matchesStatus && matchesDay;
    }).toList();
  }

  int get _totalPages {
    final total = _filteredTransactions.length;
    return total == 0 ? 1 : ((total + _pageSize - 1) ~/ _pageSize);
  }

  List<SalesTransactionData> get _pageTransactions {
    final filtered = _filteredTransactions;
    final start = (_page - 1) * _pageSize;
    if (start >= filtered.length) {
      return const [];
    }
    return filtered.skip(start).take(_pageSize).toList();
  }

  SalesSaleDetailData? get _selectedDetail {
    final transaction = _selectedTransaction;
    if (transaction == null) {
      return null;
    }
    if (transaction.number == mockSalesSaleDetail.saleNumber) {
      return mockSalesSaleDetail;
    }
    return SalesSaleDetailData(
      saleNumber: transaction.number,
      dateTime: transaction.dateTime,
      orderLabel: transaction.orderLabel,
      paymentMethod: transaction.paymentMethod,
      items: mockSaleItems,
      subtotal: transaction.total,
      cashReceived: transaction.paymentMethod == SalesPaymentMethod.cash ? transaction.total + 5000 : transaction.total,
      change: transaction.paymentMethod == SalesPaymentMethod.cash ? 5000 : 0,
      invoice: SalesInvoiceData(
        status: transaction.documentStatus,
        number: transaction.invoiceNumber,
        customerName: mockSaleInvoice.customerName,
        documentType: mockSaleInvoice.documentType,
        documentNumber: mockSaleInvoice.documentNumber,
        email: mockSaleInvoice.email,
      ),
    );
  }

  void _onPeriodChanged(SalesPeriodPreset period) {
    setState(() {
      _period = period;
      _dateRange = switch (period) {
        SalesPeriodPreset.today => DateTimeRange(start: DateTime(2026, 10, 29), end: DateTime(2026, 10, 29)),
        SalesPeriodPreset.lastSevenDays => DateTimeRange(start: mockReportStartDate, end: mockReportEndDate),
        SalesPeriodPreset.thisMonth => DateTimeRange(start: DateTime(2026, 10), end: DateTime(2026, 10, 31)),
        SalesPeriodPreset.custom => _dateRange,
      };
    });
  }

  void _onDateRangeChanged(DateTimeRange? range) {
    if (range == null) {
      return;
    }
    setState(() {
      _dateRange = range;
      _period = SalesPeriodPreset.custom;
    });
  }

  void _openDay(SalesDayData day) {
    setState(() {
      _dayFilter = day.date;
      _view = _SalesReportView.transactions;
      _page = 1;
      _selectedTransaction = _filteredTransactions.isNotEmpty ? _filteredTransactions.first : null;
    });
  }

  void _openTransactions() {
    setState(() {
      _view = _SalesReportView.transactions;
      _dayFilter = null;
      _page = 1;
      _selectedTransaction = mockSalesTransactions.first;
    });
  }

  void _backToSummary() {
    setState(() {
      _view = _SalesReportView.summary;
      _dayFilter = null;
    });
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      _page = 1;
    });
  }

  void _onPaymentMethodChanged(int? id) {
    setState(() {
      _paymentMethodFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _onOrderTypeChanged(int? id) {
    setState(() {
      _orderTypeFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _onDocumentStatusChanged(int? id) {
    setState(() {
      _documentStatusFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _clearFilters() {
    setState(() {
      _query = '';
      _paymentMethodFilterId = 0;
      _orderTypeFilterId = 0;
      _documentStatusFilterId = 0;
      _dayFilter = null;
      _page = 1;
      _searchResetToken++;
    });
  }

  void _onSelectSale(SalesTransactionData transaction) {
    setState(() => _selectedTransaction = transaction);
  }

  void _onPageChanged(int page) {
    setState(() => _page = page);
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    final isSummary = _view == _SalesReportView.summary;

    return SettingsPageLayout(
      title: isSummary ? 'Ventas' : 'Detalle de ventas',
      description: isSummary
          ? 'Consulta las ventas cobradas de tu negocio.'
          : 'Consulta y filtra las ventas registradas.',
      leading: isSummary
          ? null
          : TmButton(
              label: 'Volver al reporte',
              variant: TmButtonVariant.ghost,
              size: TmButtonSize.small,
              prefixIcon: const Icon(Icons.arrow_back),
              onPressed: _backToSummary,
            ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSummary) ...[
            SalesAlertBanner(
              pendingDocuments: mockSalesSummary.pendingDocuments,
              errorDocuments: mockSalesSummary.errorDocuments,
              onReview: _openTransactions,
            ),
            const SizedBox(width: TmSpacing.md),
          ] else ...[
            SizedBox(
              width: 300,
              child: TmDateRangePicker(value: _dateRange, onChanged: _onDateRangeChanged, hint: 'Selecciona un rango'),
            ),
            const SizedBox(width: TmSpacing.md),
          ],
          TmButton(
            label: 'Exportar',
            prefixIcon: const Icon(Icons.download_outlined),
            onPressed: () => _showPendingAction('Exportar'),
          ),
        ],
      ),
      child: isSummary
          ? SalesReportDashboardView(
              summary: mockSalesSummary,
              period: _period,
              dateRange: _dateRange,
              onPeriodChanged: _onPeriodChanged,
              onDateRangeChanged: _onDateRangeChanged,
              onViewDay: _openDay,
            )
          : SalesTransactionsView(
              transactions: _pageTransactions,
              summary: mockSalesTransactionsSummary,
              selectedTransaction: _selectedTransaction,
              selectedDetail: _selectedDetail,
              page: _page,
              totalPages: _totalPages,
              searchResetToken: _searchResetToken,
              paymentMethodFilterId: _paymentMethodFilterId,
              orderTypeFilterId: _orderTypeFilterId,
              documentStatusFilterId: _documentStatusFilterId,
              activeDayLabel: _dayFilter == null ? null : formatReportDate(_dayFilter!),
              onQueryChanged: _onQueryChanged,
              onPaymentMethodChanged: _onPaymentMethodChanged,
              onOrderTypeChanged: _onOrderTypeChanged,
              onDocumentStatusChanged: _onDocumentStatusChanged,
              onClearFilters: _clearFilters,
              onSelectSale: _onSelectSale,
              onPageChanged: _onPageChanged,
              onDownloadPdf: () => _showPendingAction('Descargar PDF'),
              onResend: () => _showPendingAction('Reenviar'),
            ),
    );
  }
}
