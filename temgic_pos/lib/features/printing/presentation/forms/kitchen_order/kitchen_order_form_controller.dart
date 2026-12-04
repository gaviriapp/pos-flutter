import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';

/// Controlador del formulario de la comanda de cocina.
abstract final class KitchenOrderFormController {
  /// Control de la impresora.
  static const printerControl = 'printer';

  /// Control del tamaño de texto.
  static const textSizeControl = 'textSize';

  /// Control de agrupar productos iguales.
  static const groupSameProductsControl = 'groupSameProducts';

  /// Control de resaltar notas de preparación.
  static const highlightPreparationNotesControl = 'highlightPreparationNotes';

  /// Control de mostrar quién tomó el pedido.
  static const showOrderTakerControl = 'showOrderTaker';

  /// Ancho de papel por defecto cuando no hay impresora.
  static const fallbackPaperWidthMm = 58;

  /// Construye el formulario de la comanda.
  static FormGroup build({required List<PrinterConfigData> printers, required KitchenOrderConfigData config}) {
    return FormGroup({
      printerControl: FormControl<int>(
        value: PrinterSelection.optionId(printers, config.printerId) ?? (printers.isEmpty ? null : 1),
        validators: [Validators.required],
      ),
      textSizeControl: FormControl<int>(value: textSizeOptionId(config.textSize), validators: [Validators.required]),
      groupSameProductsControl: FormControl<bool>(value: config.groupSameProducts),
      highlightPreparationNotesControl: FormControl<bool>(value: config.highlightPreparationNotes),
      showOrderTakerControl: FormControl<bool>(value: config.showOrderTaker),
    });
  }

  /// Valores iniciales para el formulario.
  static Map<String, Object?> valuesFor({
    required List<PrinterConfigData> printers,
    required KitchenOrderConfigData config,
  }) {
    return {
      printerControl: PrinterSelection.optionId(printers, config.printerId) ?? (printers.isEmpty ? null : 1),
      textSizeControl: textSizeOptionId(config.textSize),
      groupSameProductsControl: config.groupSameProducts,
      highlightPreparationNotesControl: config.highlightPreparationNotes,
      showOrderTakerControl: config.showOrderTaker,
    };
  }

  /// Devuelve el id de opción para un tamaño de texto.
  static int textSizeOptionId(KitchenOrderTextSize size) => size.index + 1;

  /// Devuelve el tamaño de texto para una opción del selector.
  static KitchenOrderTextSize? textSizeForOption(int? optionId) {
    if (optionId == null) {
      return null;
    }
    final index = optionId - 1;
    if (index < 0 || index >= KitchenOrderTextSize.values.length) {
      return null;
    }
    return KitchenOrderTextSize.values[index];
  }
}
