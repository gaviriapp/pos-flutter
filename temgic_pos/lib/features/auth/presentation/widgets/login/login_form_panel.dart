import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/login/login_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_brand.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel derecho del login con el formulario.
class LoginFormPanel extends StatelessWidget {
  /// Crea el panel.
  const new({
    required this.form,
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onRegister,
    super.key,
  });

  /// Formulario de inicio de sesión.
  final FormGroup form;

  /// Callback al enviar el formulario.
  final VoidCallback onSubmit;

  /// Callback al solicitar recuperar la contraseña.
  final VoidCallback onForgotPassword;

  /// Callback al solicitar el registro.
  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.lg, vertical: TmSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const AuthBrand(),
          const SizedBox(height: TmSpacing.lg),
          Text(
            'Inicia sesión',
            style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.xxs),
          Text('Accede a tu punto de venta', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          const SizedBox(height: TmSpacing.lg),
          ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                TmInput<String>(
                  formControlName: LoginFormController.usernameControl,
                  hintText: 'Usuario',
                  textInputAction: TextInputAction.next,
                  validationMessages: {ValidationMessage.required: (_) => 'Ingresa tu usuario.'},
                ),
                const SizedBox(height: TmSpacing.md),
                TmPasswordInput(
                  formControlName: LoginFormController.passwordControl,
                  hintText: 'Contraseña',
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => onSubmit(),
                  validationMessages: {ValidationMessage.required: (_) => 'Ingresa tu contraseña.'},
                ),
                const SizedBox(height: TmSpacing.md),
                Row(
                  children: [
                    const Expanded(
                      child: TmCheckbox(
                        label: 'Recordar mi sesión',
                        formControlName: LoginFormController.rememberSessionControl,
                      ),
                    ),
                    TextButton(
                      onPressed: onForgotPassword,
                      style: TextButton.styleFrom(
                        foregroundColor: colors.primary,
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        '¿Olvidaste tu contraseña?',
                        style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: TmSpacing.lg),
                ReactiveFormConsumer(
                  builder: (context, reactiveForm, child) {
                    return TmButton(
                      label: 'Ingresar',
                      suffixIcon: const Icon(Icons.arrow_forward),
                      width: double.infinity,
                      onPressed: reactiveForm.valid ? onSubmit : null,
                    );
                  },
                ),
                const SizedBox(height: TmSpacing.sm),
                TmButton(
                  label: 'Registrarse',
                  variant: TmButtonVariant.outlined,
                  width: double.infinity,
                  onPressed: onRegister,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
