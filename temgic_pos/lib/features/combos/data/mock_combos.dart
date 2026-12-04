import 'package:temgic_pos/features/combos/domain/entities/combo.dart';

/// Combos mock del menú.
const mockCombos = <Combo>[
  Combo(
    id: 'combo_1',
    name: 'Combo clásico',
    price: 26000,
    items: [
      ComboItem(productId: 'p1', quantity: 1),
      ComboItem(productId: 'p4', quantity: 1),
      ComboItem(productId: 'p7', quantity: 1),
    ],
  ),
  Combo(
    id: 'combo_2',
    name: 'Combo burrito',
    price: 24000,
    items: [
      ComboItem(productId: 'p3', quantity: 1),
      ComboItem(productId: 'p4', quantity: 1),
      ComboItem(productId: 'p7', quantity: 1),
    ],
  ),
  Combo(
    id: 'combo_3',
    name: 'Combo alitas',
    price: 28000,
    items: [
      ComboItem(productId: 'p5', quantity: 1),
      ComboItem(productId: 'p4', quantity: 1),
      ComboItem(productId: 'p7', quantity: 1),
    ],
  ),
  Combo(
    id: 'combo_4',
    name: 'Combo familiar',
    price: 65000,
    items: [
      ComboItem(productId: 'p2', quantity: 1),
      ComboItem(productId: 'p5', quantity: 2),
      ComboItem(productId: 'p4', quantity: 2),
      ComboItem(productId: 'p9', quantity: 2),
    ],
  ),
  Combo(
    id: 'combo_5',
    name: 'Combo dulce',
    price: 27000,
    active: false,
    items: [
      ComboItem(productId: 'p9', quantity: 1),
      ComboItem(productId: 'p10', quantity: 1),
      ComboItem(productId: 'p7', quantity: 1),
    ],
  ),
  Combo(
    id: 'combo_6',
    name: 'Combo vegetariano',
    price: 24000,
    items: [
      ComboItem(productId: 'p6', quantity: 1),
      ComboItem(productId: 'p4', quantity: 1),
      ComboItem(productId: 'p7', quantity: 1),
    ],
  ),
  Combo(
    id: 'combo_7',
    name: 'Combo ejecutivo',
    price: 30000,
    items: [
      ComboItem(productId: 'p1', quantity: 1),
      ComboItem(productId: 'p6', quantity: 1),
      ComboItem(productId: 'p7', quantity: 1),
    ],
  ),
  Combo(
    id: 'combo_8',
    name: 'Combo para compartir',
    price: 45000,
    active: false,
    items: [
      ComboItem(productId: 'p2', quantity: 1),
      ComboItem(productId: 'p6', quantity: 1),
      ComboItem(productId: 'p9', quantity: 1),
    ],
  ),
];
