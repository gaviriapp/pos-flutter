/// Producto de ejemplo para la sección Vender (datos mock).
class MockProduct {
  /// Crea el [MockProduct].
  const new({required this.id, required this.name, required this.price, required this.categoryId});

  /// Identificador.
  final String id;

  /// Nombre.
  final String name;

  /// Precio unitario.
  final num price;

  /// Categoría a la que pertenece.
  final String categoryId;
}

/// Lista de productos mock para la sección Vender.
const mockProducts = <MockProduct>[
  MockProduct(id: 'p1', name: 'Hamburguesa clásica', price: 17000, categoryId: 'mains'),
  MockProduct(id: 'p2', name: 'Pizza margarita', price: 25000, categoryId: 'mains'),
  MockProduct(id: 'p3', name: 'Papas fritas', price: 8000, categoryId: 'starters'),
  MockProduct(id: 'p4', name: 'Alitas BBQ', price: 19000, categoryId: 'starters'),
  MockProduct(id: 'p5', name: 'Burrito de pollo', price: 16000, categoryId: 'mains'),
  MockProduct(id: 'p6', name: 'Ensalada César', price: 14000, categoryId: 'starters'),
  MockProduct(id: 'p7', name: 'Limonada natural', price: 6000, categoryId: 'drinks'),
  MockProduct(id: 'p8', name: 'Brownie con helado', price: 12000, categoryId: 'desserts'),
];
