import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_document_type.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Sección de facturación del checkout.
class PosCheckoutBillingSection extends StatelessWidget {
  /// Crea el [PosCheckoutBillingSection].
  const new({
    required this.invoiceEnabled,
    required this.onInvoiceChanged,
    required this.documentType,
    required this.onDocumentTypeChanged,
    required this.documentNumberController,
    required this.customerNameController,
    required this.customerEmailController,
    super.key,
  });

  /// Si el cliente solicitó factura.
  final bool invoiceEnabled;

  /// Callback al activar o desactivar la factura.
  final ValueChanged<bool?> onInvoiceChanged;

  /// Tipo de documento seleccionado.
  final PosDocumentType documentType;

  /// Callback al cambiar el tipo de documento.
  final ValueChanged<int?> onDocumentTypeChanged;

  /// Controlador del número de documento.
  final TextEditingController documentNumberController;

  /// Controlador del nombre o razón social.
  final TextEditingController customerNameController;

  /// Controlador del correo electrónico.
  final TextEditingController customerEmailController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TmSwitch(label: 'Factura a nombre del cliente', value: invoiceEnabled, onChanged: onInvoiceChanged),
        AnimatedSize(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.topCenter,
          child: invoiceEnabled
              ? Padding(
                  padding: const EdgeInsets.only(top: TmSpacing.md),
                  child: _BillingForm(
                    documentType: documentType,
                    onDocumentTypeChanged: onDocumentTypeChanged,
                    documentNumberController: documentNumberController,
                    customerNameController: customerNameController,
                    customerEmailController: customerEmailController,
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

/// Formulario de datos de facturación.
class _BillingForm extends StatelessWidget {
  const new({
    required this.documentType,
    required this.onDocumentTypeChanged,
    required this.documentNumberController,
    required this.customerNameController,
    required this.customerEmailController,
  });

  final PosDocumentType documentType;
  final ValueChanged<int?> onDocumentTypeChanged;
  final TextEditingController documentNumberController;
  final TextEditingController customerNameController;
  final TextEditingController customerEmailController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TmDropdown(
                labelText: 'Tipo de documento',
                items: [for (final type in PosDocumentType.values) TmSelectItem(id: type.id, name: type.label)],
                value: documentType.id,
                onChanged: onDocumentTypeChanged,
              ),
            ),
            const SizedBox(width: TmSpacing.md),
            Expanded(
              child: TmInput<String>(
                controller: documentNumberController,
                labelText: 'Número de documento',
                hintText: '12345678',
              ),
            ),
          ],
        ),
        const SizedBox(height: TmSpacing.md),
        TmInput<String>(
          controller: customerNameController,
          labelText: 'Nombre completo o razón social',
          hintText: 'María Pérez',
        ),
        const SizedBox(height: TmSpacing.md),
        TmInput<String>(
          controller: customerEmailController,
          labelText: 'Correo electrónico',
          hintText: 'maria.perez@example.com',
          helperText: 'Para enviar la factura por correo.',
          keyboardType: TextInputType.emailAddress,
        ),
      ],
    );
  }
}
