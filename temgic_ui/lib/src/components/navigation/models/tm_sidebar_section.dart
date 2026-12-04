import 'package:flutter/widgets.dart';

/// Sección de un `TmSidebarAccordion`.
///
/// El estado [isOpen] es controlado por el padre: el componente notifica el
/// cambio con `onToggleSection` y la app vuelve a construir la lista con el
/// nuevo estado.
@immutable
class TmSidebarSection {
  /// Crea la sección.
  const TmSidebarSection({
    required this.id,
    required this.title,
    this.icon,
    this.isOpen = false,
    this.enabled = true,
    this.items = const [],
  });

  /// Identificador único de la sección.
  final String id;

  /// Título visible de la sección.
  final String title;

  /// Icono opcional a la izquierda del título.
  final IconData? icon;

  /// Si el submenú está expandido.
  final bool isOpen;

  /// Si la sección se puede expandir o colapsar.
  final bool enabled;

  /// Ítems del submenú.
  final List<TmSidebarItem> items;

  /// Si la sección tiene ítems para mostrar.
  bool get hasItems => items.isNotEmpty;
}

/// Ítem de submenú de un `TmSidebarAccordion`.
@immutable
class TmSidebarItem {
  /// Crea el ítem.
  const TmSidebarItem({required this.id, required this.label, this.icon, this.enabled = true});

  /// Identificador único del ítem.
  final String id;

  /// Texto visible.
  final String label;

  /// Icono opcional a la izquierda del texto.
  final IconData? icon;

  /// Si el ítem se puede seleccionar.
  final bool enabled;
}
