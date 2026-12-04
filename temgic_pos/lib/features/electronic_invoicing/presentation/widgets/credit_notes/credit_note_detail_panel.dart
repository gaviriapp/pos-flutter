import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/credit_notes/credit_note_models.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/credit_notes/credit_note_status_badge.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel lateral con el detalle de una nota crédito.
class CreditNoteDetailPanel extends StatelessWidget {
  /// Crea el panel.
  const new({
    required this.note,
    required this.onClose,
    required this.onViewInvoice,
    required this.onViewPdf,
    required this.onDownloadXml,
    super.key,
  });

  /// Nota crédito seleccionada.
  final CreditNoteData note;

  /// Callback para cerrar el panel.
  final VoidCallback onClose;

  /// Callback para abrir la factura original.
  final VoidCallback onViewInvoice;

  /// Callback para ver el PDF de la nota.
  final VoidCallback onViewPdf;

  /// Callback para descargar el XML de la nota.
  final VoidCallback onDownloadXml;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TmSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CreditNoteDetailHeader(note: note, onClose: onClose),
            const SizedBox(height: TmSpacing.sm),
            _CreditNoteMeta(note: note),
            const SizedBox(height: TmSpacing.lg),
            _CreditNoteInfo(note: note, onViewInvoice: onViewInvoice),
            const SizedBox(height: TmSpacing.md),
            Divider(height: 1, color: colors.divider),
            const SizedBox(height: TmSpacing.md),
            _CreditNoteAdjustment(adjustment: note.adjustment),
            const SizedBox(height: TmSpacing.lg),
            _CreditNoteValue(value: note.value),
            const SizedBox(height: TmSpacing.md),
            _CreditNoteActions(onViewPdf: onViewPdf, onDownloadXml: onDownloadXml),
          ],
        ),
      ),
    );
  }
}

class _CreditNoteDetailHeader extends StatelessWidget {
  const new({required this.note, required this.onClose});

  final CreditNoteData note;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Text(
            'Nota crédito ${note.number}',
            style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
        ),
        TmIconButton(icon: Icons.close, tooltip: 'Cerrar', size: TmButtonSize.small, onPressed: onClose),
      ],
    );
  }
}

class _CreditNoteMeta extends StatelessWidget {
  const new({required this.note});

  final CreditNoteData note;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Text(
            formatInvoicingDateTime(note.issuedAt),
            style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
          ),
        ),
        CreditNoteStatusBadge(status: note.status),
      ],
    );
  }
}

class _CreditNoteInfo extends StatelessWidget {
  const new({required this.note, required this.onViewInvoice});

  final CreditNoteData note;
  final VoidCallback onViewInvoice;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CreditNoteInfoRow(
          label: 'Factura original',
          child: Align(
            alignment: Alignment.centerLeft,
            child: _InvoiceLink(label: note.invoiceNumber, onPressed: onViewInvoice),
          ),
        ),
        _CreditNoteInfoRow(
          label: 'Cliente',
          child: Text(note.customerName, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
        ),
        _CreditNoteInfoRow(
          label: 'Motivo',
          child: Text(note.reason, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
        ),
      ],
    );
  }
}

class _CreditNoteInfoRow extends StatelessWidget {
  const new({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.only(bottom: TmSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 112,
            child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _InvoiceLink extends StatelessWidget {
  const new({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: tm.colors.primary,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.primary)),
          const SizedBox(width: TmSpacing.xxs),
          Icon(Icons.open_in_new, size: TmSizes.iconSm, color: tm.colors.primary),
        ],
      ),
    );
  }
}

class _CreditNoteAdjustment extends StatelessWidget {
  const new({required this.adjustment});

  final CreditNoteAdjustmentData adjustment;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Detalle del ajuste',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                '${adjustment.quantity} × ${adjustment.description}',
                style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
              ),
            ),
            const SizedBox(width: TmSpacing.sm),
            Text(adjustment.amount.toCurrency(), style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
          ],
        ),
        if (adjustment.note != null) ...[
          const SizedBox(height: TmSpacing.xxs),
          Text(adjustment.note!, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        ],
      ],
    );
  }
}

class _CreditNoteValue extends StatelessWidget {
  const new({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(TmRadius.sm)),
      child: Row(
        children: [
          Expanded(
            child: Text('Valor de la nota', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
          ),
          Text(
            value.toCurrency(),
            style: tm.textTheme.bodySemiBold.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _CreditNoteActions extends StatelessWidget {
  const new({required this.onViewPdf, required this.onDownloadXml});

  final VoidCallback onViewPdf;
  final VoidCallback onDownloadXml;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TmButton(label: 'Ver PDF', size: TmButtonSize.small, onPressed: onViewPdf),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: TmButton(
            label: 'Descargar XML',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            onPressed: onDownloadXml,
          ),
        ),
      ],
    );
  }
}
