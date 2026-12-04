import 'dart:async';

import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';

/// Carrusel de contenido de TEMGIC UI (fotos, promos, tarjetas).
///
/// ## Ejemplo:
/// ```dart
/// TmCarousel(
///   height: 200,
///   showIndicators: true,
///   children: [
///     Image.network('...'),
///     Image.network('...'),
///   ],
/// )
/// ```
class TmCarousel extends StatefulWidget {
  /// Contenido de cada página
  final List<Widget> children;

  /// Alto del carrusel
  final double height;

  /// Si muestra los indicadores (dots)
  final bool showIndicators;

  /// Si avanza automáticamente
  final bool autoPlay;

  /// Intervalo del auto play
  final Duration autoPlayInterval;

  /// Fracción del viewport por página (1.0 = página completa)
  final double viewportFraction;

  /// Callback cuando cambia la página
  final ValueChanged<int>? onPageChanged;

  const TmCarousel({
    super.key,
    required this.children,
    this.height = 200,
    this.showIndicators = true,
    this.autoPlay = false,
    this.autoPlayInterval = const Duration(seconds: 4),
    this.viewportFraction = 1.0,
    this.onPageChanged,
  });

  @override
  State<TmCarousel> createState() => _TmCarouselState();
}

class _TmCarouselState extends State<TmCarousel> {
  late final PageController _controller;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: widget.viewportFraction);
    _startAutoPlay();
  }

  @override
  void didUpdateWidget(TmCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.autoPlay != widget.autoPlay ||
        oldWidget.autoPlayInterval != widget.autoPlayInterval ||
        oldWidget.children.length != widget.children.length) {
      _timer?.cancel();
      _startAutoPlay();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    if (!widget.autoPlay || widget.children.length <= 1) {
      return;
    }

    _timer = Timer.periodic(widget.autoPlayInterval, (_) {
      if (!mounted || !_controller.hasClients) {
        return;
      }
      final next = (_currentPage + 1) % widget.children.length;
      _controller.animateToPage(next, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.children.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
              widget.onPageChanged?.call(index);
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.viewportFraction < 1 ? TmSpacing.xs : 0),
                child: widget.children[index],
              );
            },
          ),
        ),
        if (widget.showIndicators) ...[
          const SizedBox(height: TmSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.children.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _currentPage ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _currentPage ? colors.primary : colors.surfaceDisabled,
                    borderRadius: BorderRadius.circular(TmRadius.full),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
