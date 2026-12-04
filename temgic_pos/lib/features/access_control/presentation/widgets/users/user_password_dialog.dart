import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/forms.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/users/user_password_rules_checklist.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal para cambiar la contraseña de un usuario.
class UserPasswordDialog extends StatefulWidget {
  /// Crea el modal.
  const new({required this.userName, required this.onClose, required this.onSave, super.key});

  /// Nombre del usuario al que se le cambia la contraseña.
  final String userName;

  /// Callback para cerrar el modal sin guardar.
  final VoidCallback onClose;

  /// Callback al guardar la nueva contraseña.
  final ValueChanged<UserPasswordParams> onSave;

  /// Abre el modal y devuelve los params guardados.
  static Future<UserPasswordParams?> show(BuildContext context, {required String userName}) {
    return TmDialog.showContent<UserPasswordParams>(
      context,
      maxWidth: 520,
      barrierDismissible: false,
      content: UserPasswordDialog(
        userName: userName,
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        onSave: (params) => Navigator.of(context, rootNavigator: true).pop(params),
      ),
    );
  }

  @override
  State<UserPasswordDialog> createState() => _UserPasswordDialogState();
}

class _UserPasswordDialogState extends State<UserPasswordDialog> {
  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = UserPasswordFormController.build();
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _save() {
    _form.markAllAsTouched();
    if (!UserPasswordFormController.canSubmit(_form)) {
      return;
    }

    final params = UserPasswordFormMapper.fromForm(_form);
    if (params == null) {
      return;
    }

    widget.onSave(params);
  }

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return SizedBox(
      width: double.infinity,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85),
        child: ColoredBox(
          color: colors.background,
          child: ReactiveForm(
            formGroup: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.md),
                  child: _UserPasswordDialogHeader(userName: widget.userName, onClose: widget.onClose),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(TmSpacing.lg, 0, TmSpacing.lg, TmSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TmPasswordInput(
                          formControlName: UserPasswordFormController.passwordControl,
                          labelText: 'Nueva contraseña',
                          hintText: 'Escribe la nueva contraseña',
                          autofocus: true,
                          validationMessages: {ValidationMessage.required: (_) => 'Ingresa la nueva contraseña.'},
                        ),
                        const SizedBox(height: TmSpacing.md),
                        TmPasswordInput(
                          formControlName: UserPasswordFormController.confirmPasswordControl,
                          labelText: 'Confirmar contraseña',
                          hintText: 'Repite la nueva contraseña',
                          validationMessages: {
                            ValidationMessage.required: (_) => 'Repite la nueva contraseña.',
                            ValidationMessage.mustMatch: (_) => 'Las contraseñas no coinciden.',
                          },
                        ),
                        const SizedBox(height: TmSpacing.md),
                        ReactiveFormConsumer(
                          builder: (context, form, child) {
                            return UserPasswordRulesChecklist(results: UserPasswordFormController.ruleResults(form));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Divider(height: 1, color: colors.divider),
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.lg),
                  child: ReactiveFormConsumer(
                    builder: (context, form, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TmButton(label: 'Volver', variant: TmButtonVariant.outlined, onPressed: widget.onClose),
                          const SizedBox(width: TmSpacing.md),
                          TmButton(
                            label: 'Guardar contraseña',
                            onPressed: UserPasswordFormController.canSubmit(form) ? _save : null,
                          ),
                        ],
                      );
                    },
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

class _UserPasswordDialogHeader extends StatelessWidget {
  const new({required this.userName, required this.onClose});

  final String userName;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Cambiar contraseña',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                'Define una nueva contraseña para $userName.',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        TmIconButton(icon: Icons.close, tooltip: 'Cerrar', onPressed: onClose),
      ],
    );
  }
}
