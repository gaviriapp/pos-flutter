import 'package:flutter/material.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/cash_register/data/mock_shift.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/active_shift_header.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/cash_movements_section.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/shift_actions_bar.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pantalla de gestión de un turno de caja activo.
///
/// Compone la cabecera con métricas, la tabla de movimientos y la barra de
/// acciones inferior. No ejecuta lógica de negocio: notifica las acciones con
/// sus callbacks.
class ActiveShiftView extends StatelessWidget {
  /// Crea el [ActiveShiftView].
  const new({
    required this.shiftData,
    required this.movementsList,
    required this.onAddMoney,
    required this.onCloseRegister,
    required this.onWithdrawMoney,
    super.key,
  });

  /// Información general del turno.
  final MockShift shiftData;

  /// Movimientos de caja del turno.
  final List<MockCashMovement> movementsList;

  /// Acción para ingresar dinero.
  final VoidCallback onAddMoney;

  /// Acción para cerrar el turno.
  final VoidCallback onCloseRegister;

  /// Acción para sacar dinero.
  final VoidCallback onWithdrawMoney;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(TmRadius.xl),
      child: ColoredBox(
        color: AppTheme.activeShiftBackground,
        child: Padding(
          padding: const EdgeInsets.all(TmSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ActiveShiftHeader(shift: shiftData),
              const SizedBox(height: TmSpacing.xl),
              Expanded(child: CashMovementsSection(movements: movementsList)),
              const SizedBox(height: TmSpacing.lg),
              ShiftActionsBar(
                onAddMoney: onAddMoney,
                onCloseRegister: onCloseRegister,
                onWithdrawMoney: onWithdrawMoney,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
