import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/order_types/presentation/models/order_types_config_data.dart';

/// Controlador del formulario de tipos de pedido.
abstract final class OrderTypesFormController {
  /// Nombre del control de pedidos en el local.
  static const inLocalControl = 'inLocal';

  /// Nombre del control de asignación de mesas.
  static const useTablesControl = 'useTables';

  /// Nombre del control de pedidos para llevar.
  static const takeawayControl = 'takeaway';

  /// Nombre del control de pedidos a domicilio.
  static const deliveryControl = 'delivery';

  /// Construye el formulario de tipos de pedido.
  static FormGroup build({OrderTypesConfigData? config}) {
    return FormGroup({
      inLocalControl: FormControl<bool>(value: config?.inLocal ?? true),
      useTablesControl: FormControl<bool>(value: config?.useTables ?? true),
      takeawayControl: FormControl<bool>(value: config?.takeaway ?? true),
      deliveryControl: FormControl<bool>(value: config?.delivery ?? true),
    });
  }
}
