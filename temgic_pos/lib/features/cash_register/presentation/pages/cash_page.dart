import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/features/cash_register/presentation/pages/active_shift_page.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/open_cash_register_view.dart';
import 'package:temgic_pos/shared/widgets/pos_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Cash register section (Turno): apertura del turno (solo UI por ahora).
class CashRegisterPage extends StatelessWidget {
  /// Route name for this page.
  static const routeName = 'cash_register';

  /// Creates the [CashRegisterPage].
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return PosPageLayout(
      main: OpenCashRegisterView(
        illustrationAsset: 'assets/images/cash_register.webp',
        backgroundColor: TmTheme.of(context).colors.surface,
        onSubmit: (base) => context.pushNamed(ActiveShiftPage.routeName, extra: base),
      ),
    );
  }
}
