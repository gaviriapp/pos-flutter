import 'package:flutter/widgets.dart';

/// Ítem de navegación de TEMGIC UI.
///
/// Modelo compartido por `TmBottomBar`, `TmSidebar` y `TmTabs`.
@immutable
class TmNavigationItem {
  const TmNavigationItem({required this.label, this.icon, this.badge, this.enabled = true});

  /// Texto del ítem
  final String label;

  /// Ícono del ítem (opcional; los tabs pueden ir sin ícono)
  final IconData? icon;

  /// Contador/etiqueta opcional (ej. pedidos pendientes)
  final String? badge;

  /// Si el ítem se puede seleccionar
  final bool enabled;
}
