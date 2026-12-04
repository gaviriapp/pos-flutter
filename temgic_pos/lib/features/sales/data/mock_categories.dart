/// Categoría de ejemplo para el menú de Vender (datos mock).
class MockCategory {
  /// Crea el [MockCategory].
  const new({required this.id, required this.name, this.iconPath});

  /// Identificador.
  final String id;

  /// Nombre visible.
  final String name;

  /// Ruta opcional a un SVG/PNG. Si es null se usa un icono Material.
  final String? iconPath;
}

/// Lista de categorías mock para la sección Vender.
const mockCategories = <MockCategory>[
  MockCategory(id: 'all', name: 'Todos'),
  MockCategory(id: 'mains', name: 'Platos fuertes'),
  MockCategory(id: 'starters', name: 'Entradas'),
  MockCategory(id: 'drinks', name: 'Bebidas'),
  MockCategory(id: 'desserts', name: 'Postres'),
];
