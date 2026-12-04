import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/credit_notes/credit_note_models.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Badge del estado de una nota crédito.
class CreditNoteStatusBadge extends StatelessWidget {
  /// Crea el badge.
  const new({required this.status, super.key});

  /// Estado de la nota.
  final CreditNoteStatus status;

  @override
  Widget build(BuildContext context) {
    final variant = switch (status) {
      CreditNoteStatus.validated => TmBadgeVariant.success,
      CreditNoteStatus.pending => TmBadgeVariant.warning,
      CreditNoteStatus.rejected => TmBadgeVariant.error,
    };

    return TmBadge(label: status.label, variant: variant, style: TmBadgeStyle.soft);
  }
}
