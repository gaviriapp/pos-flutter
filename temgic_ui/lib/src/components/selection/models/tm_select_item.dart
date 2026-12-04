import 'package:flutter/material.dart';

/// Ítem seleccionable de TEMGIC UI (modelo de UI compartido).
///
/// Todos los componentes de selección (dropdown, radio, multi-select,
/// segmented control, picker/search select y selector de métodos de pago)
/// reciben una lista de estos y devuelven el [id] del seleccionado.
///
/// ## Ejemplo:
/// ```dart
/// const TmSelectItem(id: 1, name: 'Efectivo', icon: Icons.payments_outlined)
/// ```
@immutable
class TmSelectItem {
  const TmSelectItem({required this.id, required this.name, this.icon, this.subtitle, this.enabled = true});

  /// Identificador único devuelto en los callbacks `onChanged`
  final int id;

  /// Texto visible de la opción
  final String name;

  /// Ícono opcional (usado por selectores con ícono, ej. métodos de pago)
  final IconData? icon;

  /// Subtítulo opcional
  final String? subtitle;

  /// Si la opción se puede seleccionar
  final bool enabled;
}
