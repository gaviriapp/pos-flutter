import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/documents/invoicing_document_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/documents/mock_invoicing_documents.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_summary_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/documents/invoicing_document_detail_panel.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/documents/invoicing_documents_filters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/documents/invoicing_documents_table_panel.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Documentos de facturación electrónica.
class ElectronicInvoicingDocumentsPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsElectronicInvoicingDocuments';

  /// Creates the [ElectronicInvoicingDocumentsPage].
  const new({super.key});

  @override
  State<ElectronicInvoicingDocumentsPage> createState() => _ElectronicInvoicingDocumentsPageState();
}

class _ElectronicInvoicingDocumentsPageState extends State<ElectronicInvoicingDocumentsPage> {
  String _query = '';
  int _statusFilterId = 3;
  DateTimeRange _dateRange = DateTimeRange(start: mockInvoicingToday, end: mockInvoicingToday);
  String? _selectedDocumentId;
  int _searchResetToken = 0;

  @override
  void initState() {
    super.initState();
    final documents = _filterDocuments();
    _selectedDocumentId = documents.isEmpty ? null : documents.first.id;
  }

  List<InvoicingDocumentData> _filterDocuments() {
    final query = _query.trim().toLowerCase();

    return mockInvoicingDocuments.where((document) {
      final matchesQuery =
          query.isEmpty ||
          document.saleNumber.toLowerCase().contains(query) ||
          (document.invoiceNumber?.toLowerCase().contains(query) ?? false) ||
          document.customerName.toLowerCase().contains(query);
      final matchesStatus = switch (_statusFilterId) {
        1 => document.status == InvoicingDocumentStatus.issued,
        2 => document.status == InvoicingDocumentStatus.pending,
        3 => document.status == InvoicingDocumentStatus.error,
        _ => true,
      };
      return matchesQuery && matchesStatus && _isWithinDateRange(document.issuedAt);
    }).toList();
  }

  bool _isWithinDateRange(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    final start = DateTime(_dateRange.start.year, _dateRange.start.month, _dateRange.start.day);
    final end = DateTime(_dateRange.end.year, _dateRange.end.month, _dateRange.end.day);
    return !day.isBefore(start) && !day.isAfter(end);
  }

  void _syncSelection() {
    final documents = _filterDocuments();
    if (documents.isEmpty) {
      _selectedDocumentId = null;
      return;
    }
    if (!documents.any((document) => document.id == _selectedDocumentId)) {
      _selectedDocumentId = documents.first.id;
    }
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      _syncSelection();
    });
  }

  void _onStatusChanged(int? statusId) {
    setState(() {
      _statusFilterId = statusId ?? 0;
      _syncSelection();
    });
  }

  void _clearFilters() {
    setState(() {
      _query = '';
      _statusFilterId = 0;
      _searchResetToken++;
      _syncSelection();
    });
  }

  Future<void> _pickDateRange() async {
    final range = await showDateRangePicker(
      context: context,
      initialDateRange: _dateRange,
      firstDate: DateTime(2025),
      lastDate: DateTime(2027, 12, 31),
    );
    if (!mounted || range == null) {
      return;
    }
    setState(() {
      _dateRange = range;
      _syncSelection();
    });
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  String get _dateLabel {
    if (isSameInvoicingDay(_dateRange.start, _dateRange.end)) {
      if (isSameInvoicingDay(_dateRange.start, mockInvoicingToday)) {
        return 'Hoy · ${formatInvoicingDate(_dateRange.start)}';
      }
      return formatInvoicingDate(_dateRange.start);
    }
    return '${formatInvoicingDate(_dateRange.start)} – ${formatInvoicingDate(_dateRange.end)}';
  }

  @override
  Widget build(BuildContext context) {
    final documents = _filterDocuments();
    final selectedIndex = documents.indexWhere((document) => document.id == _selectedDocumentId);
    final selectedDocument = selectedIndex >= 0 ? documents[selectedIndex] : null;

    return SettingsPageLayout(
      title: 'Documentos',
      description: 'Consulta tus facturas electrónicas y resuelve errores de emisión.',
      leading: TmButton(
        label: 'Volver al resumen',
        variant: TmButtonVariant.ghost,
        size: TmButtonSize.small,
        prefixIcon: const Icon(Icons.arrow_back),
        onPressed: () => context.goNamed(ElectronicInvoicingSummaryPage.routeName),
      ),
      trailing: TmButton(
        label: _dateLabel,
        variant: TmButtonVariant.outlined,
        size: TmButtonSize.small,
        prefixIcon: const Icon(Icons.calendar_today_outlined),
        onPressed: _pickDateRange,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InvoicingDocumentsFilters(
              searchResetToken: _searchResetToken,
              statusFilterId: _statusFilterId,
              onQueryChanged: _onQueryChanged,
              onStatusChanged: _onStatusChanged,
              onClear: _clearFilters,
            ),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: InvoicingDocumentsTablePanel(
                    documents: documents,
                    selectedDocumentId: _selectedDocumentId,
                    onSelectDocument: (document) => setState(() => _selectedDocumentId = document.id),
                  ),
                ),
                if (selectedDocument != null) ...[
                  const SizedBox(width: TmSpacing.md),
                  SizedBox(
                    width: 400,
                    child: InvoicingDocumentDetailPanel(
                      document: selectedDocument,
                      onClose: () => setState(() => _selectedDocumentId = null),
                      onCorrectData: () => _showPendingAction('Corregir datos'),
                      onViewSale: () => _showPendingAction('Ver venta'),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: TmSpacing.lg),
          ],
        ),
      ),
    );
  }
}
