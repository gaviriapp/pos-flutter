import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Imagen de TEMGIC UI a partir de una ruta local o remota.
///
/// Resuelve automáticamente SVG (`.svg`) y raster (`.png`, `.webp`, etc.).
/// Widget interno compartido por componentes que aceptan un `iconPath`.
class TmAssetImage extends StatelessWidget {
  /// Crea el [TmAssetImage].
  const TmAssetImage({required this.path, required this.size, this.fit = BoxFit.contain, super.key});

  /// Ruta del recurso: asset local o URL `http(s)`.
  final String path;

  /// Tamaño cuadrado del recurso.
  final double size;

  /// Ajuste del recurso dentro del área.
  final BoxFit fit;

  bool get _isNetwork => path.startsWith('http://') || path.startsWith('https://');

  bool get _isSvg => path.toLowerCase().endsWith('.svg');

  @override
  Widget build(BuildContext context) {
    if (_isSvg) {
      return _isNetwork
          ? SvgPicture.network(
              path,
              width: size,
              height: size,
              fit: fit,
              placeholderBuilder: (_) => SizedBox(width: size, height: size),
            )
          : SvgPicture.asset(path, width: size, height: size, fit: fit);
    }

    return _isNetwork
        ? Image.network(
            path,
            width: size,
            height: size,
            fit: fit,
            errorBuilder: (_, _, _) => SizedBox(width: size, height: size),
          )
        : Image.asset(
            path,
            width: size,
            height: size,
            fit: fit,
            errorBuilder: (_, _, _) => SizedBox(width: size, height: size),
          );
  }
}
