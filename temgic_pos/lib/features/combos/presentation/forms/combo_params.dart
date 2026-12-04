import 'package:temgic_pos/features/combos/domain/entities/combo.dart';

/// Parámetros capturados en el formulario de combo.
class ComboParams {
  /// Crea los params.
  const new({required this.name, required this.price, required this.active, required this.items});

  /// Nombre del combo.
  final String name;

  /// Precio de venta en unidad mínima de la moneda.
  final int price;

  /// Si el combo está activo.
  final bool active;

  /// Productos incluidos.
  final List<ComboItem> items;
}
