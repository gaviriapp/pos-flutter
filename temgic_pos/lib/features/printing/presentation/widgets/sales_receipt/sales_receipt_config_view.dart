import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/sales_receipt/forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/mock_receipt_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/mock_receipt_preview_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/receipt_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/sales_receipt/receipt_preview.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/sales_receipt/receipt_settings_panel.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_preview_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Configuración del recibo de venta.
class SalesReceiptConfigView extends StatefulWidget {
  /// Crea la vista.
  const new({required this.printers, super.key});

  /// Impresoras disponibles.
  final List<PrinterConfigData> printers;

  @override
  State<SalesReceiptConfigView> createState() => _SalesReceiptConfigViewState();
}

class _SalesReceiptConfigViewState extends State<SalesReceiptConfigView> {
  late final FormGroup _form;
  ReceiptConfigData _savedConfig = mockReceiptConfig;

  @override
  void initState() {
    super.initState();
    _form = ReceiptFormController.build(printers: widget.printers, config: _savedConfig);
  }

  @override
  void didUpdateWidget(covariant SalesReceiptConfigView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final control = _form.control(ReceiptFormController.printerControl);
    final optionId = control.value as int?;
    if (optionId != null && optionId > widget.printers.length) {
      control.value = widget.printers.isEmpty ? null : 1;
    }
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = ReceiptFormMapper.fromForm(_form, printers: widget.printers);
    if (params == null) {
      return;
    }

    setState(() {
      _savedConfig = ReceiptConfigData(
        printerId: params.printerId,
        showLogo: params.showLogo,
        showAddressAndPhone: params.showAddressAndPhone,
        showUnitPrice: params.showUnitPrice,
        showCashierName: params.showCashierName,
        footerMessage: params.footerMessage,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Configuración del recibo guardada.')));
  }

  void _discard() {
    _form.reset(
      value: ReceiptFormController.valuesFor(printers: widget.printers, config: _savedConfig),
    );
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cambios descartados.')));
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: SingleChildScrollView(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ReceiptSettingsPanel(printers: widget.printers, onDiscard: _discard, onSave: _save),
            ),
            const SizedBox(width: TmSpacing.md),
            Expanded(
              child: ReactiveFormConsumer(
                builder: (context, form, child) {
                  final printer = PrinterSelection.forOption(
                    widget.printers,
                    form.control(ReceiptFormController.printerControl).value as int?,
                  );

                  return PrintingPreviewPanel(
                    title: 'Vista previa del recibo',
                    paperWidthMm: printer?.paperWidthMm ?? ReceiptFormController.fallbackPaperWidthMm,
                    child: ReceiptPreview(
                      data: mockReceiptPreview,
                      showLogo: form.control(ReceiptFormController.showLogoControl).value as bool? ?? false,
                      showAddressAndPhone:
                          form.control(ReceiptFormController.showAddressAndPhoneControl).value as bool? ?? false,
                      showUnitPrice: form.control(ReceiptFormController.showUnitPriceControl).value as bool? ?? false,
                      showCashierName:
                          form.control(ReceiptFormController.showCashierNameControl).value as bool? ?? false,
                      footerMessage: form.control(ReceiptFormController.footerMessageControl).value as String? ?? '',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
