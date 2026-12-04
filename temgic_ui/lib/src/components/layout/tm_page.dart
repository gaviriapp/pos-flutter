import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Página raíz de TEMGIC UI.
///
/// Aporta la estructura consistente de una página que inicia en el router:
/// [Scaffold] (con [appBar] opcional), fondo del design system, [SafeArea],
/// padding y scroll.
///
/// Para páginas que viven dentro de un shell de navegación (por ejemplo un
/// `ShellRoute` de go_router con bottom bar), usa [TmPage.content]: no crea
/// [Scaffold] ni permite agregar `appBar`, porque el shell ya los provee.
///
/// ## Ejemplos:
/// ```dart
/// // Página raíz del router
/// TmPage(
///   appBar: AppBar(title: const Text('Inicio')),
///   child: const HomeView(),
/// )
///
/// // Página hija de un ShellRoute (el shell tiene el Scaffold)
/// TmPage.content(child: const ProfileView())
/// ```
class TmPage extends StatelessWidget {
  /// Contenido de la página
  final Widget child;

  /// AppBar opcional (solo disponible en la página raíz)
  final PreferredSizeWidget? appBar;

  /// Padding del contenido. Por defecto [TmSpacing.md] (16).
  final EdgeInsetsGeometry padding;

  /// Si el contenido debe poder hacer scroll. Por defecto `true`.
  final bool scrollable;

  /// Si se debe aplicar [SafeArea]. Por defecto `true`.
  final bool safeArea;

  /// Color de fondo de la página
  final Color? backgroundColor;

  final bool _useScaffold;

  /// Crea una página raíz con [Scaffold].
  const TmPage({
    super.key,
    required this.child,
    this.appBar,
    this.padding = const EdgeInsets.all(TmSpacing.md),
    this.scrollable = true,
    this.safeArea = true,
    this.backgroundColor,
  }) : _useScaffold = true;

  /// Crea el contenido de una página embebida en un shell de navegación.
  ///
  /// No crea [Scaffold] ni `appBar`; el shell (con su bottom bar) ya los
  /// provee. Si no se define [backgroundColor], hereda el del shell.
  const TmPage.content({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(TmSpacing.md),
    this.scrollable = true,
    this.safeArea = true,
    this.backgroundColor,
  }) : appBar = null,
       _useScaffold = false;

  @override
  Widget build(BuildContext context) {
    Widget content = scrollable
        ? SingleChildScrollView(padding: padding, child: child)
        : Padding(padding: padding, child: child);

    if (safeArea) {
      content = SafeArea(child: content);
    }

    if (_useScaffold) {
      return Scaffold(
        appBar: appBar,
        backgroundColor: backgroundColor ?? TmTheme.of(context).colors.background,
        body: content,
      );
    }

    if (backgroundColor == null) {
      return content;
    }

    return ColoredBox(color: backgroundColor!, child: content);
  }
}
