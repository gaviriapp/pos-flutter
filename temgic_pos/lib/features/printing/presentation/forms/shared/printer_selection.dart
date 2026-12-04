import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';

/// Helpers para mapear impresoras con opciones de dropdown.
abstract final class PrinterSelection {
  /// Devuelve el id de opción del dropdown para [printerId].
  static int? optionId(List<PrinterConfigData> printers, String? printerId) {
    if (printerId == null) {
      return null;
    }
    for (var index = 0; index < printers.length; index++) {
      if (printers[index].id == printerId) {
        return index + 1;
      }
    }
    return null;
  }

  /// Devuelve la impresora para una opción del dropdown.
  static PrinterConfigData? forOption(List<PrinterConfigData> printers, int? optionId) {
    if (optionId == null) {
      return null;
    }
    final index = optionId - 1;
    if (index < 0 || index >= printers.length) {
      return null;
    }
    return printers[index];
  }
}
