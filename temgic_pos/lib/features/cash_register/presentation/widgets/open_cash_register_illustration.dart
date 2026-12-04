import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Ilustración de la vista de apertura de caja.
///
/// Renderiza [asset] según su tipo:
/// - `.svg` con `flutter_svg` (asset local o URL `http(s)`).
/// - Otros formatos (`.webp`, `.png`, ...) con [Image].
///
/// [child] tiene prioridad sobre [asset], para pasar un widget propio.
class OpenCashRegisterIllustration extends StatelessWidget {
  /// Crea el [OpenCashRegisterIllustration].
  const new({super.key, this.asset, this.child});

  /// Ruta del recurso visual: `.svg`, `.webp`, `.png`, ..., local o remoto.
  final String? asset;

  /// Widget directo de la ilustración (tiene prioridad sobre [asset]).
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    if (child != null) {
      return child!;
    }

    final path = asset;
    if (path == null) {
      return const SizedBox.shrink();
    }

    final isNetwork = path.startsWith('http://') || path.startsWith('https://');
    final isSvg = path.toLowerCase().endsWith('.svg');

    if (isSvg) {
      return isNetwork ? SvgPicture.network(path) : SvgPicture.asset(path);
    }

    return isNetwork
        ? Image.network(path, fit: BoxFit.contain, errorBuilder: (_, _, _) => const SizedBox.shrink())
        : Image.asset(path, fit: BoxFit.contain, errorBuilder: (_, _, _) => const SizedBox.shrink());
  }
}
