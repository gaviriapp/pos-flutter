import 'package:flutter/material.dart';
import 'package:temgic_pos/features/payment_methods/presentation/models/payment_method_config_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Fila de un método de pago con su switch de activación.
class PaymentMethodToggleTile extends StatelessWidget {
  /// Crea la fila.
  const new({required this.method, required this.onChanged, this.showDivider = true, super.key});

  /// Método de pago a mostrar.
  final PaymentMethodConfigData method;

  /// Callback al cambiar el estado del método.
  final ValueChanged<bool> onChanged;

  /// Si muestra el divisor inferior.
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
          child: Row(
            children: [
              Expanded(
                child: Text(method.name, style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
              ),
              const SizedBox(width: TmSpacing.md),
              Text(
                method.isActive ? 'Activo' : 'Inactivo',
                style: tm.textTheme.bodyRegular.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(width: TmSpacing.xs),
              TmSwitch(value: method.isActive, onChanged: (value) => onChanged(value ?? false)),
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, color: colors.divider),
      ],
    );
  }
}
