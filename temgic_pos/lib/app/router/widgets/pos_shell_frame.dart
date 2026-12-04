import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/layout/pos_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Marco visual compartido por los shells del POS.
///
/// Pinta el fondo primario, la card de contenido con márgenes y, opcionalmente,
/// el logo flotante que se superpone entre la barra y la card.
class PosShellFrame extends StatelessWidget {
  /// Crea el marco.
  const new({
    required this.child,
    this.appBar,
    this.logo,
    this.cardPadding = const EdgeInsets.all(TmSpacing.md),
    this.bodyPadding = const EdgeInsets.only(left: TmSpacing.md, right: TmSpacing.md, bottom: TmSpacing.md),
    this.radius = TmRadius.xl,
    super.key,
  });

  /// Contenido dentro de la card.
  final Widget child;

  /// Barra superior opcional.
  final PreferredSizeWidget? appBar;

  /// Logo flotante opcional.
  final Widget? logo;

  /// Padding interno de la card.
  final EdgeInsetsGeometry cardPadding;

  /// Margen de la card respecto al fondo primario.
  final EdgeInsetsGeometry bodyPadding;

  /// Radio de la card.
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;
    final appBarHeight = appBar?.preferredSize.height ?? 0;
    final logoTop = math.max(0, appBarHeight - (posShellAvatarSize / 2)).toDouble();

    return Stack(
      fit: StackFit.expand,
      children: [
        Scaffold(
          backgroundColor: colors.primary,
          appBar: appBar,
          body: Padding(
            padding: bodyPadding,
            child: TmCard(
              radius: radius,
              width: double.infinity,
              height: double.infinity,
              padding: cardPadding,
              child: ClipRRect(borderRadius: BorderRadius.circular(radius), child: child),
            ),
          ),
        ),
        if (logo != null) Positioned(left: TmSpacing.xxl, top: logoTop, child: logo!),
      ],
    );
  }
}
