import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../../foundations/typography/tm_font_weights.dart';
import '../common/tm_asset_image.dart';

/// Variantes visuales de [TmMetricCard].
enum TmMetricCardVariant {
  /// Tarjeta clara con valor en el color primario.
  light,

  /// Tarjeta con fondo primario y contenido en color `onPrimary`.
  primary,
}

/// Tarjeta de métrica o resumen financiero de TEMGIC UI.
///
/// Muestra una burbuja superior sobresaliente con un icono (PNG, SVG o widget),
/// un título y un valor con subrayado decorativo parcial.
///
/// ## Ejemplo:
/// ```dart
/// TmMetricCard(
///   title: 'Base inicial',
///   value: '\$ 100.000',
///   iconAsset: 'assets/images/cash_register.webp',
/// )
/// ```
class TmMetricCard extends StatelessWidget {
  /// Crea el [TmMetricCard].
  const TmMetricCard({
    required this.title,
    required this.value,
    this.iconAsset,
    this.icon,
    this.variant = TmMetricCardVariant.light,
    this.onTap,
    this.width,
    super.key,
  });

  /// Título o categoría de la métrica.
  final String title;

  /// Valor ya formateado por la app.
  final String value;

  /// Ruta del icono: `.png`, `.webp`, `.svg`, asset local o URL `http(s)`.
  /// Se ignora si [icon] no es null.
  final String? iconAsset;

  /// Widget directo del icono (tiene prioridad sobre [iconAsset]).
  final Widget? icon;

  /// Variante visual de la tarjeta.
  final TmMetricCardVariant variant;

  /// Callback al tocar la tarjeta (null = no interactiva).
  final VoidCallback? onTap;

  /// Ancho fijo de la tarjeta. Si es null se ajusta al contenido.
  final double? width;

  static const double _bubbleSize = 72;
  static const double _bubbleOverlap = 36;
  static const double _iconSize = 46;
  static const double _iconTop = (_bubbleSize - _iconSize) / 2;
  static const double _underlineWidth = 48;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isPrimary = variant == TmMetricCardVariant.primary;
    final background = isPrimary ? colors.primary : colors.background;
    final foreground = isPrimary ? colors.onPrimary : colors.textPrimary;
    final accent = isPrimary ? colors.onPrimary : colors.primary;

    final card = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: _bubbleSize,
              height: _bubbleSize,
              decoration: BoxDecoration(color: background, shape: BoxShape.circle),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: _bubbleOverlap),
          child: SizedBox(
            width: width == null ? null : double.infinity,
            child: Ink(
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(TmRadius.lg),
                boxShadow: tm.shadows.sm,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.lg, TmSpacing.md, TmSpacing.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: tm.textTheme.bodySMMedium.copyWith(color: foreground),
                    ),
                    const SizedBox(height: TmSpacing.xxs),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        value,
                        textAlign: TextAlign.center,
                        style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: accent),
                      ),
                    ),
                    const SizedBox(height: TmSpacing.xs),
                    Container(
                      width: _underlineWidth,
                      height: 2,
                      decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(TmRadius.full)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: _iconTop,
          left: 0,
          right: 0,
          child: Center(
            child: _MetricIcon(asset: iconAsset, icon: icon, size: _iconSize, fallbackColor: accent),
          ),
        ),
      ],
    );

    final sizedCard = width == null ? card : SizedBox(width: width, child: card);

    return Material(
      type: MaterialType.transparency,
      child: onTap == null
          ? sizedCard
          : InkWell(onTap: onTap, borderRadius: BorderRadius.circular(TmRadius.lg), child: sizedCard),
    );
  }
}

/// Icono de la burbuja superior.
class _MetricIcon extends StatelessWidget {
  const _MetricIcon({required this.size, required this.fallbackColor, this.asset, this.icon});

  final String? asset;
  final Widget? icon;
  final double size;
  final Color fallbackColor;

  @override
  Widget build(BuildContext context) {
    final direct = icon;
    if (direct != null) {
      return direct;
    }

    final path = asset;
    if (path != null) {
      return TmAssetImage(path: path, size: size);
    }

    return Icon(Icons.insights_outlined, size: size, color: fallbackColor);
  }
}
