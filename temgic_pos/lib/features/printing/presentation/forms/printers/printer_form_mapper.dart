import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/printers/printer_form_controller.dart';
import 'package:temgic_pos/features/printing/presentation/forms/printers/printer_params.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_device_data.dart';

/// Mapper del formulario de impresora.
abstract final class PrinterFormMapper {
  /// Extrae los params del formulario.
  static PrinterParams? fromForm(FormGroup form, {required List<PrinterDeviceData> devices}) {
    final deviceOptionId = form.control(PrinterFormController.deviceControl).value as int?;
    final device = _deviceFor(devices, deviceOptionId);
    final name = (form.control(PrinterFormController.nameControl).value as String? ?? '').trim();
    final paperWidthMm = form.control(PrinterFormController.paperWidthControl).value as int?;

    if (device == null || name.isEmpty || paperWidthMm == null) {
      return null;
    }
    if (!PrinterFormController.paperWidthOptions.contains(paperWidthMm)) {
      return null;
    }

    return PrinterParams(deviceId: device.id, name: name, paperWidthMm: paperWidthMm);
  }

  static PrinterDeviceData? _deviceFor(List<PrinterDeviceData> devices, int? optionId) {
    if (optionId == null) {
      return null;
    }
    final index = optionId - 1;
    if (index < 0 || index >= devices.length) {
      return null;
    }
    return devices[index];
  }
}
