import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/user_password_rule.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Lista de requisitos de contraseña con su estado actual.
class UserPasswordRulesChecklist extends StatelessWidget {
  /// Crea la lista de requisitos.
  const new({required this.results, super.key});

  /// Resultados de las reglas evaluadas.
  final List<UserPasswordRuleResult> results;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return const SizedBox.shrink();
    }

    final colors = TmTheme.of(context).colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(TmSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceVariant,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var index = 0; index < results.length; index++) ...[
            if (index > 0) const SizedBox(height: TmSpacing.xs),
            _UserPasswordRuleRow(result: results[index]),
          ],
        ],
      ),
    );
  }
}

class _UserPasswordRuleRow extends StatelessWidget {
  const new({required this.result});

  final UserPasswordRuleResult result;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final (icon, color) = switch (result.status) {
      UserPasswordRuleStatus.pending => (Icons.radio_button_unchecked, colors.iconTertiary),
      UserPasswordRuleStatus.valid => (Icons.check_circle, colors.success),
      UserPasswordRuleStatus.invalid => (Icons.error, colors.error),
    };

    return Row(
      children: [
        Icon(icon, size: TmSizes.iconSm, color: color),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: Text(result.message, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        ),
      ],
    );
  }
}
