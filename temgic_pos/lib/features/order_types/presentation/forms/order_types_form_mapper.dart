import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/order_types/presentation/forms/order_types_form_controller.dart';
import 'package:temgic_pos/features/order_types/presentation/forms/order_types_params.dart';

/// Mapper del formulario de tipos de pedido.
abstract final class OrderTypesFormMapper {
  /// Extrae los params del formulario.
  static OrderTypesParams fromForm(FormGroup form) {
    final inLocal = form.control(OrderTypesFormController.inLocalControl).value as bool? ?? false;
    final useTables = inLocal && (form.control(OrderTypesFormController.useTablesControl).value as bool? ?? false);

    return OrderTypesParams(
      inLocal: inLocal,
      useTables: useTables,
      takeaway: form.control(OrderTypesFormController.takeawayControl).value as bool? ?? false,
      delivery: form.control(OrderTypesFormController.deliveryControl).value as bool? ?? false,
    );
  }
}
