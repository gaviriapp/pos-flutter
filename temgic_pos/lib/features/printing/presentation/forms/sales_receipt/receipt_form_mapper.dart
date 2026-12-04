import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/sales_receipt/receipt_form_controller.dart';
import 'package:temgic_pos/features/printing/presentation/forms/sales_receipt/receipt_params.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';

/// Mapper del formulario de configuración del recibo.
abstract final class ReceiptFormMapper {
  /// Extrae los params del formulario.
  static ReceiptParams? fromForm(FormGroup form, {required List<PrinterConfigData> printers}) {
    final printer = PrinterSelection.forOption(
      printers,
      form.control(ReceiptFormController.printerControl).value as int?,
    );
    if (printer == null) {
      return null;
    }

    return ReceiptParams(
      printerId: printer.id,
      showLogo: form.control(ReceiptFormController.showLogoControl).value as bool? ?? false,
      showAddressAndPhone: form.control(ReceiptFormController.showAddressAndPhoneControl).value as bool? ?? false,
      showUnitPrice: form.control(ReceiptFormController.showUnitPriceControl).value as bool? ?? false,
      showCashierName: form.control(ReceiptFormController.showCashierNameControl).value as bool? ?? false,
      footerMessage: (form.control(ReceiptFormController.footerMessageControl).value as String? ?? '').trim(),
    );
  }
}
