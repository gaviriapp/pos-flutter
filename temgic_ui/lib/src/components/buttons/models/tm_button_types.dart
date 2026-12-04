import 'package:flutter/material.dart';

import '../../../foundations/tm_sizes.dart';
import '../../../foundations/tm_spacing.dart';
import '../../../foundations/typography/tm_text_theme.dart';

/// Variantes visuales de los botones de TEMGIC UI.
enum TmButtonVariant {
  /// Relleno con el color primario del tema (acción principal)
  primary,

  /// Relleno con el color secundario del tema
  secondary,

  /// Fondo transparente con borde y texto en color primario
  outlined,

  /// Sin fondo ni borde; texto en color primario y hover con fondo sutil
  ghost,

  /// Relleno con el color de error (acciones destructivas)
  danger,
}

/// Tamaños de los botones de TEMGIC UI.
enum TmButtonSize {
  /// 36px de alto, tipografía `bodySM` e iconos de 16px
  small,

  /// 48px de alto, tipografía `bodyMedium` e iconos de 20px
  medium,

  /// 56px de alto, tipografía `bodyMedium` e iconos de 24px
  large,
}

/// Helpers de tokens para [TmButtonSize].
extension TmButtonSizeX on TmButtonSize {
  /// Altura del control
  double get height => switch (this) {
    TmButtonSize.small => TmSizes.controlSm,
    TmButtonSize.medium => TmSizes.controlMd,
    TmButtonSize.large => TmSizes.controlLg,
  };

  /// Tamaño de íconos y spinner
  double get iconSize => switch (this) {
    TmButtonSize.small => TmSizes.iconSm,
    TmButtonSize.medium => TmSizes.iconMd,
    TmButtonSize.large => TmSizes.iconLg,
  };

  /// Padding horizontal
  double get horizontalPadding => switch (this) {
    TmButtonSize.small => TmSpacing.md,
    TmButtonSize.medium => TmSpacing.lg,
    TmButtonSize.large => TmSpacing.xl,
  };

  /// Estilo del label
  TextStyle textStyle(TmTextTheme textTheme) => switch (this) {
    TmButtonSize.small => textTheme.bodySM,
    TmButtonSize.medium => textTheme.bodyMedium,
    TmButtonSize.large => textTheme.bodyMedium,
  };
}
