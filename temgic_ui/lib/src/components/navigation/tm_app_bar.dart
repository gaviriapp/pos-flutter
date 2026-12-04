import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../foundations/theme/tm_theme.dart';

/// Variantes de [TmAppBar].
enum TmAppBarVariant {
  /// Fondo de superficie con borde inferior sutil
  surface,

  /// Fondo con el color primario del tema
  primary,
}

/// App bar de TEMGIC UI.
///
/// Envuelve el `AppBar` de Flutter para conservar el botón de atrás y la
/// semántica, con el estilo del design system. Implementa
/// [PreferredSizeWidget], por lo que se puede pasar a `TmPage(appBar:)` o a
/// `Scaffold.appBar`.
///
/// ## Ejemplo:
/// ```dart
/// TmAppBar(
///   title: 'Inicio',
///   actions: [TmIconButton(icon: Icons.search, onPressed: () {})],
/// )
/// ```
class TmAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Título (estilizado por el DS)
  final String? title;

  /// Widget de título custom (tiene prioridad sobre [title])
  final Widget? titleWidget;

  /// Widget del leading (por defecto el botón de atrás)
  final Widget? leading;

  /// Acciones al final de la barra
  final List<Widget>? actions;

  /// Widget inferior (ej. `TmTabs`)
  final PreferredSizeWidget? bottom;

  /// Si el título se centra
  final bool centerTitle;

  /// Si Flutter debe mostrar el botón de atrás automáticamente
  final bool automaticallyImplyLeading;

  /// Variante visual
  final TmAppBarVariant variant;

  const TmAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.bottom,
    this.centerTitle = false,
    this.automaticallyImplyLeading = true,
    this.variant = TmAppBarVariant.surface,
  });

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final isSurface = variant == TmAppBarVariant.surface;
    final background = isSurface ? colors.surface : colors.primary;
    final foreground = isSurface ? colors.textPrimary : colors.onPrimary;

    return AppBar(
      backgroundColor: background,
      foregroundColor: foreground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: leading,
      actions: actions,
      bottom: bottom,
      titleTextStyle: tm.textTheme.bodySemiBold.copyWith(color: foreground),
      iconTheme: IconThemeData(color: foreground),
      systemOverlayStyle: isSurface ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      shape: isSurface ? Border(bottom: BorderSide(color: colors.divider)) : null,
      title: titleWidget ?? (title == null ? null : Text(title!)),
    );
  }
}
