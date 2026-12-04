import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/credit_notes/credit_note_models.dart';

/// Rango de fechas mock por defecto de las notas crédito.
final DateTimeRange mockCreditNotesDateRange = DateTimeRange(start: DateTime(2026, 11, 9), end: DateTime(2026, 11, 15));

/// Notas crédito mock del negocio.
final List<CreditNoteData> mockCreditNotes = [
  CreditNoteData(
    number: 'NC-018',
    issuedAt: DateTime(2026, 11, 15, 11, 6),
    invoiceNumber: 'FV-1041',
    customerName: 'María Pérez',
    reason: 'Devolución parcial',
    value: 18000,
    status: CreditNoteStatus.validated,
    adjustment: const CreditNoteAdjustmentData(
      quantity: 1,
      description: 'Hamburguesa clásica',
      amount: 18000,
      note: 'La factura original incluía 2 unidades.',
    ),
  ),
  CreditNoteData(
    number: 'NC-017',
    issuedAt: DateTime(2026, 11, 13, 16, 22),
    invoiceNumber: 'FV-0998',
    customerName: 'Carlos Ruiz',
    reason: 'Devolución total',
    value: 38000,
    status: CreditNoteStatus.validated,
    adjustment: const CreditNoteAdjustmentData(
      quantity: 2,
      description: 'Menú ejecutivo',
      amount: 38000,
      note: 'Se anuló la factura original.',
    ),
  ),
  CreditNoteData(
    number: 'NC-016',
    issuedAt: DateTime(2026, 11, 11, 9, 15),
    invoiceNumber: 'FV-0942',
    customerName: 'Laura Gómez',
    reason: 'Ajuste de precio',
    value: 5000,
    status: CreditNoteStatus.validated,
    adjustment: const CreditNoteAdjustmentData(
      quantity: 1,
      description: 'Hamburguesa clásica',
      amount: 5000,
      note: 'Corrección del precio unitario registrado.',
    ),
  ),
];
