import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Barra inferior de acciones del turno activo.
class ShiftActionsBar extends StatelessWidget {
  /// Crea el [ShiftActionsBar].
  const new({required this.onAddMoney, required this.onCloseRegister, required this.onWithdrawMoney, super.key});

  /// Callback para ingresar dinero al turno.
  final VoidCallback onAddMoney;

  /// Callback para cerrar la caja.
  final VoidCallback onCloseRegister;

  /// Callback para sacar dinero del turno.
  final VoidCallback onWithdrawMoney;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TmButton(
            label: 'Ingresar dinero',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.large,
            prefixIcon: const Icon(Icons.add_circle_outline),
            onPressed: onAddMoney,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: TmButton(
            label: 'Cerrar caja',
            size: TmButtonSize.large,
            prefixIcon: const Icon(Icons.lock_outline),
            onPressed: onCloseRegister,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: TmButton(
            label: 'Sacar dinero',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.large,
            prefixIcon: const Icon(Icons.remove_circle_outline),
            onPressed: onWithdrawMoney,
          ),
        ),
      ],
    );
  }
}
