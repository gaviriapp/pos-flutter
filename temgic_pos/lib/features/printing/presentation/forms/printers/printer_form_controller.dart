import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_device_data.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de impresora.
abstract final class PrinterFormController {
  /// Nombre del control del dispositivo.
  static const deviceControl = 'device';

  /// Nombre del control del nombre en el POS.
  static const nameControl = 'name';

  /// Nombre del control del ancho de papel.
  static const paperWidthControl = 'paperWidth';

  /// Anchos de papel disponibles en milímetros.
  static const paperWidthOptions = [58, 80];

  /// Ancho de papel por defecto.
  static const defaultPaperWidthMm = 80;

  /// Construye el formulario de impresora.
  static FormGroup build({required List<PrinterDeviceData> devices, PrinterConfigData? printer}) {
    return FormGroup({
      deviceControl: FormControl<int>(
        value: deviceOptionId(devices, printer?.deviceId) ?? (devices.isEmpty ? null : 1),
        validators: [Validators.required],
      ),
      nameControl: FormControl<String>(
        value: printer?.name ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      paperWidthControl: FormControl<int>(
        value: printer?.paperWidthMm ?? defaultPaperWidthMm,
        validators: [Validators.required],
      ),
    });
  }

  /// Devuelve el id de opción del dropdown para [deviceId].
  static int? deviceOptionId(List<PrinterDeviceData> devices, String? deviceId) {
    if (deviceId == null) {
      return null;
    }
    for (var index = 0; index < devices.length; index++) {
      if (devices[index].id == deviceId) {
        return index + 1;
      }
    }
    return null;
  }
}
