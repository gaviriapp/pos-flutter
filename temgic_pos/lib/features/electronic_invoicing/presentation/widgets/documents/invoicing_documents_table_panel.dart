import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/documents/invoicing_document_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/documents/invoicing_document_status_badge.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel con la tabla de documentos electrónicos.
class InvoicingDocumentsTablePanel extends StatelessWidget {
  /// Crea el panel.
  const new({required this.documents, required this.selectedDocumentId, required this.onSelectDocument, super.key});

  /// Documentos filtrados.
  final List<InvoicingDocumentData> documents;

  /// Id del documento seleccionado.
  final String? selectedDocumentId;

  /// Callback al seleccionar un documento.
  final ValueChanged<InvoicingDocumentData> onSelectDocument;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final selectedIndex = documents.indexWhere((document) => document.id == selectedDocumentId);
    final countLabel = documents.length == 1 ? '1 documento' : '${documents.length} documentos';

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            countLabel,
            style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.sm),
          if (documents.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: TmSpacing.xl),
              child: TmEmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'Sin documentos',
                description: 'No hay documentos que coincidan con los filtros.',
              ),
            )
          else ...[
            TmTable(
              columns: const [
                TmTableColumn(label: 'Fecha', flex: 3),
                TmTableColumn(label: 'Factura', flex: 2),
                TmTableColumn(label: 'Venta', flex: 2),
                TmTableColumn(label: 'Cliente', flex: 3),
                TmTableColumn(label: 'Total', flex: 2, alignment: Alignment.centerRight),
                TmTableColumn(label: ''),
                TmTableColumn(label: 'Estado', flex: 3),
              ],
              selectedRowIndex: selectedIndex >= 0 ? selectedIndex : null,
              selectedRowBorderColor: colors.primary,
              onRowTap: (index) => onSelectDocument(documents[index]),
              rows: [
                for (final document in documents)
                  TmTableRow(
                    cells: [
                      Text(
                        '${formatInvoicingShortDate(document.issuedAt)} · '
                        '${formatInvoicingTime24(document.issuedAt)}',
                        style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                      ),
                      Text(
                        document.invoiceNumber ?? '—',
                        style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                      ),
                      Text(
                        '#${document.saleNumber}',
                        style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                      ),
                      Text(document.customerName, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                      Text(
                        document.total.toCurrency(),
                        style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                      ),
                      const SizedBox.shrink(),
                      InvoicingDocumentStatusBadge(status: document.status),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: TmSpacing.sm),
            Text(
              'Mostrando ${documents.length} de ${documents.length} '
              '${documents.length == 1 ? 'documento' : 'documentos'}',
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
