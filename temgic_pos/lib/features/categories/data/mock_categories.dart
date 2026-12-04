import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';

/// Categorías mock del catálogo.
const mockCategories = <ProductCategory>[
  ProductCategory(id: 'mains', name: 'Platos fuertes'),
  ProductCategory(id: 'starters', name: 'Entradas'),
  ProductCategory(id: 'drinks', name: 'Bebidas'),
  ProductCategory(id: 'desserts', name: 'Postres'),
  ProductCategory(id: 'specials', name: 'Especiales', active: false),
];
