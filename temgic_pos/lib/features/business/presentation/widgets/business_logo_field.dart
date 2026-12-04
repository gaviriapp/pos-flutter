import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Área de logo del formulario de datos del negocio.
class BusinessLogoField extends StatelessWidget {
  /// Crea el campo de logo.
  const new({required this.logo, required this.uploading, required this.onUpload, super.key});

  /// Logo actual del negocio.
  final Uint8List? logo;

  /// Si se está seleccionando un archivo.
  final bool uploading;

  /// Callback para subir un logo.
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 150,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: colors.surfaceVariant,
              borderRadius: BorderRadius.circular(TmRadius.lg),
              border: Border.all(color: colors.borderSubtle),
            ),
            child: logo == null
                ? const _EmptyLogo()
                : Image.memory(
                    logo!,
                    fit: BoxFit.contain,
                    gaplessPlayback: true,
                    errorBuilder: (context, error, stackTrace) => const _EmptyLogo(),
                  ),
          ),
          const SizedBox(height: TmSpacing.sm),
          Center(
            child: TmButton(
              label: 'Subir logo',
              variant: TmButtonVariant.outlined,
              size: TmButtonSize.small,
              loading: uploading,
              onPressed: onUpload,
            ),
          ),
          const SizedBox(height: TmSpacing.xs),
          Text(
            'Logo opcional',
            textAlign: TextAlign.center,
            style: tm.textTheme.label.copyWith(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _EmptyLogo extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.image_outlined, size: TmSizes.iconLg, color: colors.textDisabled),
        const SizedBox(height: TmSpacing.xs),
        Text('Sin logo', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
      ],
    );
  }
}
