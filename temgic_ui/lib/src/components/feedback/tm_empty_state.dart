import 'package:flutter/material.dart';

import '../../foundations/tm_spacing.dart';
import 'tm_state_view.dart';

/// Estado vacío de TEMGIC UI (listas o búsquedas sin resultados).
///
/// ## Ejemplo:
/// ```dart
/// TmEmptyState(
///   icon: Icons.inbox_outlined,
///   title: 'Sin pedidos',
///   description: 'Cuando recibas pedidos aparecerán aquí.',
///   action: TmButton(label: 'Actualizar', onPressed: () {}),
/// )
/// ```
class TmEmptyState extends StatelessWidget {
  /// Ícono principal
  final IconData? icon;

  /// Título
  final String title;

  /// Descripción opcional
  final String? description;

  /// Acción opcional (botón, link, etc.)
  final Widget? action;

  /// Padding del bloque
  final EdgeInsetsGeometry padding;

  const TmEmptyState({
    super.key,
    required this.title,
    this.icon,
    this.description,
    this.action,
    this.padding = const EdgeInsets.all(TmSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    return TmStateView(icon: icon, title: title, description: description, action: action, padding: padding);
  }
}
