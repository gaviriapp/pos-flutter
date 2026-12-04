import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/document_status_badge.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla paginada de transacciones.
class SalesTransactionsTable extends StatelessWidget {
  /// Crea la tabla.
  const new({
    required this.transactions,
    required this.selectedTransaction,
    required this.onSelectSale,
    required this.page,
    required this.totalPages,
    required this.onPageChanged,
    super.key,
  });

  /// Transacciones de la página actual.
  final List<SalesTransactionData> transactions;

  /// Transacción seleccionada.
  final SalesTransactionData? selectedTransaction;

  /// Callback al seleccionar una venta.
  final ValueChanged<SalesTransactionData> onSelectSale;

  /// Página actual.
  final int page;

  /// Total de páginas.
  final int totalPages;

  /// Callback al cambiar de página.
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final selectedIndex = transactions.indexWhere((transaction) => transaction.number == selectedTransaction?.number);

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: TmTable(
                columns: const [
                  TmTableColumn(label: 'Venta', flex: 2),
                  TmTableColumn(label: 'Fecha y hora', flex: 3),
                  TmTableColumn(label: 'Pedido', flex: 2),
                  TmTableColumn(label: 'Método de pago', flex: 2),
                  TmTableColumn(label: 'Total', flex: 2, alignment: Alignment.centerRight),
                  TmTableColumn(label: 'Documento', flex: 2, alignment: Alignment.center),
                ],
                selectedRowIndex: selectedIndex >= 0 ? selectedIndex : null,
                onRowTap: (index) => onSelectSale(transactions[index]),
                rows: [
                  for (final transaction in transactions)
                    TmTableRow(
                      cells: [
                        _SaleIdCell(
                          transaction: transaction,
                          selected: transaction.number == selectedTransaction?.number,
                        ),
                        Text(
                          formatReportDateTime(transaction.dateTime),
                          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                        ),
                        Text(transaction.orderLabel, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                        Text(
                          transaction.paymentMethod.label,
                          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                        ),
                        Text(
                          transaction.total.toCurrency(),
                          style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary),
                        ),
                        DocumentStatusBadge(status: transaction.documentStatus),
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
      ),
    );
  }
}

class _SaleIdCell extends StatelessWidget {
  const new({required this.transaction, required this.selected});

  final SalesTransactionData transaction;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: TmSpacing.xxs),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? colors.primary : Colors.transparent,
              border: Border.all(color: selected ? colors.primary : colors.border, width: selected ? 3 : 1.5),
            ),
          ),
          const SizedBox(width: TmSpacing.xs),
          Flexible(
            child: Text(
              '#${transaction.number}',
              overflow: TextOverflow.ellipsis,
              style: tm.textTheme.bodySMMedium.copyWith(color: selected ? colors.primary : colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
