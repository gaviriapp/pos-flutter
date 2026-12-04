import 'package:flutter/material.dart';
import 'package:temgic_pos/features/printing/presentation/forms/sales_receipt/forms.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_form_footer.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_printer_selector.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_toggle_row.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tarjeta de configuración del recibo de venta.
class ReceiptSettingsPanel extends StatelessWidget {
  /// Crea el panel.
  const new({required this.printers, required this.onDiscard, required this.onSave, super.key});

  /// Impresoras disponibles.
  final List<PrinterConfigData> printers;

  /// Callback para descartar cambios.
  final VoidCallback onDiscard;

  /// Callback para guardar cambios.
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          PrintingPrinterSelector(
            title: 'Impresora del recibo',
            printers: printers,
            controlName: ReceiptFormController.printerControl,
            validationMessage: 'Selecciona una impresora para el recibo.',
          ),
          Divider(height: TmSpacing.xl, color: colors.divider),
          Text(
            'Personalizar recibo',
            style: tm.textTheme.bodySemiBold.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.xs),
          const PrintingToggleRow(label: 'Mostrar logo', controlName: ReceiptFormController.showLogoControl),
          const PrintingToggleRow(
            label: 'Mostrar dirección y teléfono',
            controlName: ReceiptFormController.showAddressAndPhoneControl,
          ),
          const PrintingToggleRow(
            label: 'Mostrar precio unitario',
            controlName: ReceiptFormController.showUnitPriceControl,
          ),
          const PrintingToggleRow(
            label: 'Mostrar nombre del cajero',
            controlName: ReceiptFormController.showCashierNameControl,
          ),
          const SizedBox(height: TmSpacing.md),
          const TmInput<String>(
            formControlName: ReceiptFormController.footerMessageControl,
            labelText: 'Mensaje al pie',
            hintText: 'Ej. ¡Gracias por tu compra!',
          ),
          Divider(height: TmSpacing.xl, color: colors.divider),
          PrintingFormFooter(onDiscard: onDiscard, onSave: onSave),
        ],
      ),
    );
  }
}
