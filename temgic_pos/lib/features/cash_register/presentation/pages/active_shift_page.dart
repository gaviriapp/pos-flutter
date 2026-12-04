import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/features/cash_register/data/mock_shift.dart';
import 'package:temgic_pos/features/cash_register/presentation/models/close_register_summary.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/active_shift_view.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/close_register_dialog.dart';
import 'package:temgic_pos/shared/widgets/pos_page_layout.dart';

/// Pantalla de turno de caja activo (mock).
class ActiveShiftPage extends StatelessWidget {
  /// Route name for this page.
  static const routeName = 'active_shift';

  /// Crea el [ActiveShiftPage].
  const new({this.baseAmount, super.key});

  /// Base inicial capturada al abrir el turno. Si es null usa el mock.
  final num? baseAmount;

  Future<void> _openCloseRegister(BuildContext context, MockShift shift) async {
    final result = await CloseRegisterDialog.show(
      context,
      shiftSummary: CloseRegisterSummary(
        cashierName: shift.cashierName,
        openedAtLabel: shift.openedAtLabel,
        initialBase: shift.initialBase,
        cashSales: shift.cashSales,
        additionalIncome: shift.additionalIncome,
        cashExpenses: shift.cashExpenses,
        transfers: shift.transfers,
        expectedCash: shift.expectedCash,
      ),
    );

    if (result == null || !context.mounted) {
      return;
    }

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final amount = baseAmount;
    final shift = amount == null ? mockShift : mockShift.copyWith(initialBase: amount.toInt());

    return PosPageLayout(
      main: ActiveShiftView(
        shiftData: shift,
        movementsList: mockCashMovements,
        onAddMoney: () {},
        onCloseRegister: () => unawaited(_openCloseRegister(context, shift)),
        onWithdrawMoney: () {},
      ),
    );
  }
}
