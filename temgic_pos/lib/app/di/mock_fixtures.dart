import 'package:temgic_pos/features/categories/data/mock_categories.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/combos/data/mock_combos.dart';
import 'package:temgic_pos/features/combos/domain/entities/combo.dart';
import 'package:temgic_pos/features/products/data/mock_products.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';

/// Categorías mock usadas por la composición temporal de la app.
///
/// Mientras no exista API, el composition root inyecta estos fixtures en las
/// páginas. Cuando cada feature tenga sus repositories/use cases/BLoCs, este
/// archivo se elimina y la composición pasa a su `di/`.
const List<ProductCategory> categoryFixtures = mockCategories;

/// Productos mock usados por la composición temporal de la app.
const List<Product> productFixtures = mockProducts;

/// Combos mock usados por la composición temporal de la app.
const List<Combo> comboFixtures = mockCombos;
