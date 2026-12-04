import 'package:temgic_pos/features/reports/presentation/models/top_products/top_product_models.dart';

/// Categorías disponibles para filtrar el ranking.
const List<String> mockTopProductCategories = ['Hamburguesas', 'Acompañantes', 'Bebidas'];

/// Productos y combos mock del ranking.
const List<TopProductData> mockTopProducts = [
  TopProductData(
    id: 'p1',
    name: 'Hamburguesa clásica',
    type: TopProductType.product,
    categoryName: 'Hamburguesas',
    quantitySold: 120,
    totalSold: 2160000,
  ),
  TopProductData(
    id: 'p2',
    name: 'Hamburguesa doble',
    type: TopProductType.product,
    categoryName: 'Hamburguesas',
    quantitySold: 80,
    totalSold: 1920000,
  ),
  TopProductData(id: 'c1', name: 'Combo clásico', type: TopProductType.combo, quantitySold: 65, totalSold: 1755000),
  TopProductData(
    id: 'p3',
    name: 'Papas fritas',
    type: TopProductType.product,
    categoryName: 'Acompañantes',
    quantitySold: 55,
    totalSold: 440000,
  ),
  TopProductData(
    id: 'p4',
    name: 'Limonada natural',
    type: TopProductType.product,
    categoryName: 'Bebidas',
    quantitySold: 50,
    totalSold: 300000,
  ),
  TopProductData(id: 'c2', name: 'Combo doble', type: TopProductType.combo, quantitySold: 45, totalSold: 1485000),
  TopProductData(
    id: 'p5',
    name: 'Aros de cebolla',
    type: TopProductType.product,
    categoryName: 'Acompañantes',
    quantitySold: 35,
    totalSold: 315000,
  ),
  TopProductData(
    id: 'p6',
    name: 'Gaseosa',
    type: TopProductType.product,
    categoryName: 'Bebidas',
    quantitySold: 25,
    totalSold: 125000,
  ),
  TopProductData(id: 'c3', name: 'Combo familiar', type: TopProductType.combo, quantitySold: 20, totalSold: 900000),
];
