import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Zona para seleccionar el logo del negocio en el registro.
class RegistrationLogoField extends StatelessWidget {
  /// Crea el campo.
  const new({
    required this.file,
    required this.picking,
    required this.onPick,
    required this.onRemove,
    this.errorText,
    super.key,
  });

  /// Archivo seleccionado.
  final TmFileItem? file;

  /// Si se está seleccionando un archivo.
  final bool picking;

  /// Callback para seleccionar o cambiar el logo.
  final VoidCallback onPick;

  /// Callback para quitar el logo.
  final VoidCallback onRemove;

  /// Error de validación del logo.
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final selectedFile = file;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: picking ? null : onPick,
            borderRadius: BorderRadius.circular(TmRadius.md),
            child: CustomPaint(
              foregroundPainter: _DashedBorderPainter(
                color: colors.primary.withValues(alpha: 0.35),
                radius: TmRadius.md,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(TmSpacing.md),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(TmRadius.md),
                ),
                child: selectedFile == null
                    ? _EmptyLogoContent(picking: picking)
                    : _SelectedLogoContent(file: selectedFile, onRemove: onRemove),
              ),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: TmSpacing.xs),
            child: Text(errorText!, style: tm.textTheme.labelRegular.copyWith(color: colors.error)),
          ),
      ],
    );
  }
}

class _EmptyLogoContent extends StatelessWidget {
  const new({required this.picking});

  final bool picking;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        SizedBox(
          width: 42,
          height: 42,
          child: picking
              ? Center(
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2, color: colors.primary),
                  ),
                )
              : Icon(Icons.add_photo_alternate_outlined, size: 42, color: colors.primary),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Haz clic para subir tu logo',
                style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text('PNG, JPG o WEBP (máx. 2 MB)', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                'Tu logo se verá en MiPOS, reportes y comprobantes.',
                style: tm.textTheme.bodySM.copyWith(color: colors.textTertiary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SelectedLogoContent extends StatelessWidget {
  const new({required this.file, required this.onRemove});

  final TmFileItem file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final bytes = file.bytes;

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(TmRadius.sm),
          child: Container(
            width: 56,
            height: 56,
            color: colors.surfaceVariant,
            child: bytes == null
                ? Icon(Icons.image_outlined, color: colors.iconSecondary)
                : Image.memory(bytes, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                file.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                '${formatTmFileSize(file.size)} · Haz clic para cambiar tu logo',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.xs),
        TmIconButton(icon: Icons.close, tooltip: 'Quitar logo', size: TmButtonSize.small, onPressed: onRemove),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const new({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0.75, 0.75, size.width - 1.5, size.height - 1.5),
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = (distance + 6).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance = end + 4;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
