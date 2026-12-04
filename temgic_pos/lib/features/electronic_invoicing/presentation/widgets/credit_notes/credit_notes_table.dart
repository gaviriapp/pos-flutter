import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/credit_notes/credit_note_models.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/credit_notes/credit_note_status_badge.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Listado de notas crédito.
class CreditNotesTable extends StatelessWidget {
  /// Crea el listado.
  const new({
    required this.notes,
    required this.selectedNote,
    required this.totalCount,
    required this.onSelectNote,
    super.key,
  });

  /// Notas visibles.
  final List<CreditNoteData> notes;

  /// Nota seleccionada.
  final CreditNoteData? selectedNote;

  /// Total de notas sin filtros.
  final int totalCount;

  /// Callback al seleccionar una nota.
  final ValueChanged<CreditNoteData> onSelectNote;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final selectedIndex = notes.indexWhere((note) => note.number == selectedNote?.number);

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            notes.length == 1 ? '1 nota crédito' : '${notes.length} notas crédito',
            style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.md),
          if (notes.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: TmSpacing.xl),
              child: TmEmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'Sin notas crédito',
                description: 'No se encontraron notas con los filtros actuales.',
              ),
            )
          else
            TmTable(
              columns: const [
                TmTableColumn(label: 'Fecha', flex: 2),
                TmTableColumn(label: 'Nota crédito', flex: 2),
                TmTableColumn(label: 'Factura', flex: 2),
                TmTableColumn(label: 'Motivo', flex: 3),
                TmTableColumn(label: 'Valor', flex: 2, alignment: Alignment.centerRight),
                TmTableColumn(label: 'Estado', flex: 2, alignment: Alignment.center),
              ],
              selectedRowIndex: selectedIndex >= 0 ? selectedIndex : null,
              selectedRowColor: colors.primarySubtle,
              selectedRowBorderColor: colors.primary,
              onRowTap: (index) => onSelectNote(notes[index]),
              rows: [
                for (final note in notes)
                  TmTableRow(
                    cells: [
                      Text(
                        formatInvoicingShortDate(note.issuedAt),
                        style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                      ),
                      Text(note.number, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
                      Text(note.invoiceNumber, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                      Text(note.reason, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                      Padding(
                        padding: const EdgeInsets.only(right: TmSpacing.sm),
                        child: Text(
                          note.value.toCurrency(),
                          style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                        ),
                      ),
                      CreditNoteStatusBadge(status: note.status),
                    ],
                  ),
              ],
            ),
          const SizedBox(height: TmSpacing.md),
          Text(
            'Mostrando ${notes.length} de $totalCount',
            style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}
