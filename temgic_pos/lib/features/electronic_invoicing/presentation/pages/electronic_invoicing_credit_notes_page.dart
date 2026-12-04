import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/credit_notes/credit_note_models.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/credit_notes/mock_credit_notes_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/credit_notes/credit_note_detail_panel.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/credit_notes/credit_notes_filters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/credit_notes/credit_notes_table.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Notas crédito de facturación electrónica.
class ElectronicInvoicingCreditNotesPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsElectronicInvoicingCreditNotes';

  /// Creates the [ElectronicInvoicingCreditNotesPage].
  const new({super.key});

  @override
  State<ElectronicInvoicingCreditNotesPage> createState() => _ElectronicInvoicingCreditNotesPageState();
}

class _ElectronicInvoicingCreditNotesPageState extends State<ElectronicInvoicingCreditNotesPage> {
  String _query = '';
  int _statusFilterId = 0;
  DateTimeRange _dateRange = mockCreditNotesDateRange;
  CreditNoteData? _selectedNote = mockCreditNotes.first;

  List<CreditNoteData> get _filteredNotes {
    final query = _query.trim().toLowerCase();
    final start = DateTime(_dateRange.start.year, _dateRange.start.month, _dateRange.start.day);
    final end = DateTime(_dateRange.end.year, _dateRange.end.month, _dateRange.end.day);

    return mockCreditNotes.where((note) {
      final noteDay = DateTime(note.issuedAt.year, note.issuedAt.month, note.issuedAt.day);
      final matchesQuery =
          query.isEmpty ||
          note.number.toLowerCase().contains(query) ||
          note.invoiceNumber.toLowerCase().contains(query) ||
          note.customerName.toLowerCase().contains(query);
      final matchesStatus = switch (_statusFilterId) {
        1 => note.status == CreditNoteStatus.validated,
        2 => note.status == CreditNoteStatus.pending,
        3 => note.status == CreditNoteStatus.rejected,
        _ => true,
      };
      final matchesDate = !noteDay.isBefore(start) && !noteDay.isAfter(end);
      return matchesQuery && matchesStatus && matchesDate;
    }).toList();
  }

  String get _periodLabel {
    if (isSameInvoicingDay(_dateRange.start, mockCreditNotesDateRange.start) &&
        isSameInvoicingDay(_dateRange.end, mockCreditNotesDateRange.end)) {
      return 'Últimos 7 días';
    }
    if (isSameInvoicingDay(_dateRange.start, _dateRange.end)) {
      return formatInvoicingDate(_dateRange.start);
    }
    return formatInvoicingShortDateRange(_dateRange);
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      _refreshSelection();
    });
  }

  void _onStatusChanged(int? id) {
    setState(() {
      _statusFilterId = id ?? 0;
      _refreshSelection();
    });
  }

  void _refreshSelection() {
    final selected = _selectedNote;
    final notes = _filteredNotes;

    if (selected != null && notes.any((note) => note.number == selected.number)) {
      return;
    }

    _selectedNote = notes.isEmpty ? null : notes.first;
  }

  Future<void> _pickDateRange() async {
    final result = await showDateRangePicker(
      context: context,
      initialDateRange: _dateRange,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
    );

    if (!mounted || result == null) {
      return;
    }

    setState(() {
      _dateRange = result;
      _refreshSelection();
    });
  }

  void _onSelectNote(CreditNoteData note) {
    setState(() => _selectedNote = note);
  }

  void _closeDetail() {
    setState(() => _selectedNote = null);
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    final notes = _filteredNotes;
    final selectedNote = _selectedNote != null && notes.any((note) => note.number == _selectedNote!.number)
        ? _selectedNote
        : null;

    return SettingsPageLayout(
      title: 'Notas crédito',
      description: 'Consulta las correcciones de tus facturas electrónicas.',
      trailing: TmButton(
        label: _periodLabel,
        variant: TmButtonVariant.outlined,
        size: TmButtonSize.small,
        prefixIcon: const Icon(Icons.calendar_today_outlined),
        onPressed: _pickDateRange,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CreditNotesFilters(
              statusFilterId: _statusFilterId,
              onQueryChanged: _onQueryChanged,
              onStatusChanged: _onStatusChanged,
            ),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CreditNotesTable(
                    notes: notes,
                    selectedNote: selectedNote,
                    totalCount: mockCreditNotes.length,
                    onSelectNote: _onSelectNote,
                  ),
                ),
                if (selectedNote != null) ...[
                  const SizedBox(width: TmSpacing.md),
                  SizedBox(
                    width: 420,
                    child: CreditNoteDetailPanel(
                      note: selectedNote,
                      onClose: _closeDetail,
                      onViewInvoice: () => _showPendingAction('Ver factura ${selectedNote.invoiceNumber}'),
                      onViewPdf: () => _showPendingAction('Ver PDF'),
                      onDownloadXml: () => _showPendingAction('Descargar XML'),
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
