import 'package:temgic_pos/features/products/domain/entities/product.dart';

/// Productos mock del catálogo.
const mockProducts = <Product>[
  Product(
    id: 'p1',
    name: 'Hamburguesa clásica',
    price: 17000,
    categoryId: 'mains',
    description: 'Carne, queso, lechuga, tomate y papas.',
  ),
  Product(
    id: 'p2',
    name: 'Pizza margarita',
    price: 25000,
    categoryId: 'mains',
    description: 'Salsa de tomate, mozzarella y albahaca.',
  ),
  Product(
    id: 'p3',
    name: 'Burrito de pollo',
    price: 16000,
    categoryId: 'mains',
    description: 'Pollo, arroz, frijoles y salsa.',
  ),
  Product(
    id: 'p4',
    name: 'Papas fritas',
    price: 8000,
    categoryId: 'starters',
    description: 'Porción de papas a la francesa.',
  ),
  Product(
    id: 'p5',
    name: 'Alitas BBQ',
    price: 19000,
    categoryId: 'starters',
    description: 'Alitas bañadas en salsa BBQ.',
  ),
  Product(
    id: 'p6',
    name: 'Ensalada César',
    price: 14000,
    categoryId: 'starters',
    description: 'Lechuga, pollo, crutones y aderezo César.',
  ),
  Product(id: 'p7', name: 'Limonada natural', price: 6000, categoryId: 'drinks', description: 'Limonada fresca.'),
  Product(
    id: 'p8',
    name: 'Té frío',
    price: 5000,
    categoryId: 'drinks',
    description: 'Té frío de la casa.',
    active: false,
  ),
  Product(
    id: 'p9',
    name: 'Brownie con helado',
    price: 12000,
    categoryId: 'desserts',
    description: 'Brownie caliente con helado de vainilla.',
  ),
  Product(
    id: 'p10',
    name: 'Cheesecake',
    price: 13000,
    categoryId: 'desserts',
    description: 'Cheesecake de frutos rojos.',
  ),
];
