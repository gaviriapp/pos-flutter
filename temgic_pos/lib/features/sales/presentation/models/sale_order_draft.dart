import 'package:temgic_pos/features/sales/presentation/models/sales_order_type.dart';

/// Borrador de la orden de venta.
///
/// Mantiene el tipo de pedido seleccionado y los datos adicionales que el
/// backend podría necesitar: mesa para consumo en el local y dirección para
/// domicilio.
class SaleOrderDraft {
  /// Crea el [SaleOrderDraft].
  const new({required this.type, this.tableNumber, this.address = ''});

  /// Tipo de pedido seleccionado.
  final SalesOrderType type;

  /// Número de mesa cuando [type] requiere mesa.
  final int? tableNumber;

  /// Dirección de entrega cuando [type] requiere dirección.
  final String address;

  /// Crea una copia con los valores indicados reemplazados.
  SaleOrderDraft copyWith({SalesOrderType? type, int? tableNumber, String? address}) {
    return SaleOrderDraft(
      type: type ?? this.type,
      tableNumber: tableNumber ?? this.tableNumber,
      address: address ?? this.address,
    );
  }
}
