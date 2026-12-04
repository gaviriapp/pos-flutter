/// Parámetros capturados en el formulario de tipos de pedido.
class OrderTypesParams {
  /// Crea los params.
  const new({required this.inLocal, required this.useTables, required this.takeaway, required this.delivery});

  /// Si los pedidos en el local están habilitados.
  final bool inLocal;

  /// Si los pedidos en el local se asignan a una mesa.
  final bool useTables;

  /// Si los pedidos para llevar están habilitados.
  final bool takeaway;

  /// Si los pedidos a domicilio están habilitados.
  final bool delivery;
}
