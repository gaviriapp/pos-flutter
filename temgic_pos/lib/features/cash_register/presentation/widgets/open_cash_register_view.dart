import 'package:flutter/material.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/open_cash_register_form.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/open_cash_register_illustration.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista de apertura de caja del POS.
///
/// Ocupa el área disponible sobre un fondo neutro ([backgroundColor]) e integra
/// la ilustración ([illustration] o [illustrationAsset]) con el formulario de
/// base inicial [OpenCashRegisterForm], separados por un divider vertical.
///
/// El título, el label "Base inicial:" y el botón usan los tokens del tema; la
/// vista no ejecuta lógica de negocio, solo notifica con [onSubmit].
class OpenCashRegisterView extends StatelessWidget {
  /// Crea el [OpenCashRegisterView].
  const new({
    super.key,
    this.initialBaseValue = 0,
    this.illustrationAsset,
    this.illustration,
    this.onSubmit,
    this.backgroundColor,
  });

  /// Valor inicial de la base (se delega al formulario).
  final num initialBaseValue;

  /// Ruta de la ilustración: `.svg`, `.webp`, `.png`, ..., local o remota.
  /// Ignorado si [illustration] no es null.
  final String? illustrationAsset;

  /// Widget directo de la ilustración (tiene prioridad sobre
  /// [illustrationAsset]).
  final Widget? illustration;

  /// Callback con el monto de la base al confirmar "Abrir turno".
  final ValueChanged<num>? onSubmit;

  /// Color de fondo de la vista. Por defecto `colors.background`.
  final Color? backgroundColor;

  /// Ancho máximo del contenido centrado.
  static const double maxContentWidth = 960;

  /// Alto máximo del área de la ilustración.
  static const double illustrationMaxHeight = 360;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ColoredBox(
      color: backgroundColor ?? colors.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxContentWidth),
          child: Padding(
            padding: const EdgeInsets.all(TmSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Abrir turno',
                  textAlign: TextAlign.center,
                  style: tm.textTheme.headingXL.copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: TmSpacing.xl),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: TmSpacing.xl),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: illustrationMaxHeight),
                            child: Center(
                              child: OpenCashRegisterIllustration(asset: illustrationAsset, child: illustration),
                            ),
                          ),
                        ),
                      ),
                      Container(width: 1, color: colors.primary),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: TmSpacing.xl),
                          child: OpenCashRegisterForm(initialBaseValue: initialBaseValue, onSubmit: onSubmit),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
