import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/layout/pos_layout.dart';
import 'package:temgic_pos/shared/state/pos_blocking_controller.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Layout base de una página del POS: contenido principal + panel de ticket
/// opcional (60/40).
///
/// Si [ticket] es null, [main] ocupa todo el ancho. Si se pasa [blocking], el
/// contenido principal se blurea y deja de recibir interacción cuando el
/// controller está bloqueado.
class PosPageLayout extends StatelessWidget {
  /// Crea el [PosPageLayout].
  const new({required this.main, this.ticket, this.blocking, this.blurSigma = 8, super.key});

  /// Contenido principal (60% cuando hay [ticket]).
  final Widget main;

  /// Panel derecho opcional (40%), normalmente un `PosTicketPanel`.
  final Widget? ticket;

  /// Controller de bloqueo del contenido principal (opcional).
  final PosBlockingController? blocking;

  /// Intensidad del blur cuando está bloqueado.
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    final controller = blocking;
    final mainContent = controller == null
        ? main
        : _BlockedContent(controller: controller, sigma: blurSigma, child: main);

    // El contenido principal arranca debajo del avatar del shell.
    final paddedMain = Padding(
      padding: const EdgeInsets.only(top: posMainTopInset),
      child: mainContent,
    );

    if (ticket == null) {
      return paddedMain;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 60, child: paddedMain),
        const SizedBox(width: TmSpacing.md),
        Expanded(flex: 40, child: ticket!),
      ],
    );
  }
}

/// Aplica blur animado y bloquea la interacción según [controller].
class _BlockedContent extends StatelessWidget {
  const new({required this.controller, required this.sigma, required this.child});

  final PosBlockingController controller;
  final double sigma;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      child: child,
      builder: (context, child) {
        return AbsorbPointer(
          absorbing: controller.blocked,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: controller.blocked ? sigma : 0),
            duration: const Duration(milliseconds: 200),
            child: child,
            builder: (context, value, inner) {
              return ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: value, sigmaY: value),
                enabled: value > 0,
                child: inner,
              );
            },
          ),
        );
      },
    );
  }
}
