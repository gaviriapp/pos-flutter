import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/sales/presentation/models/additional_fees/additional_fees_config_data.dart';

/// Controlador del formulario de cobros adicionales.
abstract final class AdditionalFeesFormController {
  /// Nombre del control del cobro de empaques.
  static const packagingEnabledControl = 'packagingEnabled';

  /// Nombre del control del valor del empaque.
  static const packagingFeeControl = 'packagingFee';

  /// Nombre del control de la forma de cobro del empaque.
  static const packagingModeControl = 'packagingMode';

  /// Nombre del control del cobro de domicilio.
  static const deliveryEnabledControl = 'deliveryEnabled';

  /// Nombre del control del valor del domicilio.
  static const deliveryFeeControl = 'deliveryFee';

  /// Nombre del control para permitir ajustar el domicilio.
  static const allowDeliveryAdjustmentControl = 'allowDeliveryAdjustment';

  /// Forma de cobro por pedido.
  static const packagingModePerOrder = 1;

  /// Forma de cobro por unidad para llevar.
  static const packagingModePerUnit = 2;

  /// Construye el formulario de cobros adicionales.
  static FormGroup build({AdditionalFeesConfigData? config}) {
    return FormGroup({
      packagingEnabledControl: FormControl<bool>(value: config?.packagingEnabled ?? true),
      packagingFeeControl: FormControl<int>(
        value: config?.packagingFee ?? 0,
        validators: [Validators.required, Validators.min(0)],
      ),
      packagingModeControl: FormControl<int>(
        value: config?.packagingMode ?? packagingModePerUnit,
        validators: [Validators.required],
      ),
      deliveryEnabledControl: FormControl<bool>(value: config?.deliveryEnabled ?? true),
      deliveryFeeControl: FormControl<int>(
        value: config?.deliveryFee ?? 0,
        validators: [Validators.required, Validators.min(0)],
      ),
      allowDeliveryAdjustmentControl: FormControl<bool>(value: config?.allowDeliveryAdjustment ?? true),
    });
  }
}
