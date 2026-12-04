import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/kitchen_order/kitchen_order_form_controller.dart';
import 'package:temgic_pos/features/printing/presentation/forms/kitchen_order/kitchen_order_params.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';

/// Mapper del formulario de la comanda de cocina.
abstract final class KitchenOrderFormMapper {
  /// Extrae los params del formulario.
  static KitchenOrderParams? fromForm(FormGroup form, {required List<PrinterConfigData> printers}) {
    final printer = PrinterSelection.forOption(
      printers,
      form.control(KitchenOrderFormController.printerControl).value as int?,
    );
    final textSize = KitchenOrderFormController.textSizeForOption(
      form.control(KitchenOrderFormController.textSizeControl).value as int?,
    );

    if (printer == null || textSize == null) {
      return null;
    }

    return KitchenOrderParams(
      printerId: printer.id,
      textSize: textSize,
      groupSameProducts: form.control(KitchenOrderFormController.groupSameProductsControl).value as bool? ?? false,
      highlightPreparationNotes:
          form.control(KitchenOrderFormController.highlightPreparationNotesControl).value as bool? ?? false,
      showOrderTaker: form.control(KitchenOrderFormController.showOrderTakerControl).value as bool? ?? false,
    );
  }
}
