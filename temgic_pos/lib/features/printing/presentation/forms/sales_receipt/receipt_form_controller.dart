import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/receipt_config_data.dart';

/// Controlador del formulario de configuración del recibo.
abstract final class ReceiptFormController {
  /// Control de la impresora.
  static const printerControl = 'printer';

  /// Control del logo.
  static const showLogoControl = 'showLogo';

  /// Control de la dirección y el teléfono.
  static const showAddressAndPhoneControl = 'showAddressAndPhone';

  /// Control del precio unitario.
  static const showUnitPriceControl = 'showUnitPrice';

  /// Control del nombre del cajero.
  static const showCashierNameControl = 'showCashierName';

  /// Control del mensaje al pie.
  static const footerMessageControl = 'footerMessage';

  /// Ancho de papel por defecto cuando no hay impresora.
  static const fallbackPaperWidthMm = 80;

  /// Construye el formulario del recibo.
  static FormGroup build({required List<PrinterConfigData> printers, required ReceiptConfigData config}) {
    return FormGroup({
      printerControl: FormControl<int>(
        value: PrinterSelection.optionId(printers, config.printerId) ?? (printers.isEmpty ? null : 1),
        validators: [Validators.required],
      ),
      showLogoControl: FormControl<bool>(value: config.showLogo),
      showAddressAndPhoneControl: FormControl<bool>(value: config.showAddressAndPhone),
      showUnitPriceControl: FormControl<bool>(value: config.showUnitPrice),
      showCashierNameControl: FormControl<bool>(value: config.showCashierName),
      footerMessageControl: FormControl<String>(value: config.footerMessage),
    });
  }

  /// Valores iniciales para el formulario.
  static Map<String, Object?> valuesFor({
    required List<PrinterConfigData> printers,
    required ReceiptConfigData config,
  }) {
    return {
      printerControl: PrinterSelection.optionId(printers, config.printerId) ?? (printers.isEmpty ? null : 1),
      showLogoControl: config.showLogo,
      showAddressAndPhoneControl: config.showAddressAndPhone,
      showUnitPriceControl: config.showUnitPrice,
      showCashierNameControl: config.showCashierName,
      footerMessageControl: config.footerMessage,
    };
  }
}
