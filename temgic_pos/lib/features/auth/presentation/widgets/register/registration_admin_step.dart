import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_admin_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_password_field.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_text_field.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Contenido del paso 3 del registro.
class RegistrationAdminStep extends StatelessWidget {
  /// Crea el paso.
  const new({required this.form, required this.onFinalize, super.key});

  /// Formulario del administrador.
  final FormGroup form;

  /// Callback para finalizar el registro.
  final VoidCallback onFinalize;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.all(TmSpacing.xl),
      child: ReactiveForm(
        formGroup: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Información del administrador',
              style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
            const SizedBox(height: TmSpacing.xxs),
            Text(
              'Crea la cuenta principal con la que administrarás tu restaurante.',
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
            const SizedBox(height: TmSpacing.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RegistrationTextField(
                    label: 'Nombres',
                    required: true,
                    formControlName: RegistrationAdminFormController.firstNameControl,
                    hint: 'Ej. Carlos',
                    textInputAction: TextInputAction.next,
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa tus nombres.'},
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: RegistrationTextField(
                    label: 'Apellidos',
                    required: true,
                    formControlName: RegistrationAdminFormController.lastNameControl,
                    hint: 'Ej. Ramirez',
                    textInputAction: TextInputAction.next,
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa tus apellidos.'},
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RegistrationTextField(
                    label: 'Nombre de usuario',
                    required: true,
                    formControlName: RegistrationAdminFormController.usernameControl,
                    hint: 'Ej. carlos.ramirez',
                    textInputAction: TextInputAction.next,
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa un nombre de usuario.'},
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: RegistrationTextField(
                    label: 'Correo electrónico',
                    required: true,
                    formControlName: RegistrationAdminFormController.emailControl,
                    hint: 'Ej. carlos@correo.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Ingresa el correo electrónico.',
                      ValidationMessage.email: (_) => 'Ingresa un correo electrónico válido.',
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RegistrationPasswordField(
                    label: 'Contraseña',
                    required: true,
                    formControlName: RegistrationAdminFormController.passwordControl,
                    hint: 'Ingresa una contraseña',
                    textInputAction: TextInputAction.next,
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa una contraseña.'},
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: RegistrationPasswordField(
                    label: 'Confirmar contraseña',
                    required: true,
                    formControlName: RegistrationAdminFormController.confirmPasswordControl,
                    hint: 'Repite la contraseña',
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => onFinalize(),
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Repite la contraseña.',
                      ValidationMessage.mustMatch: (_) => 'Las contraseñas no coinciden.',
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            Text(
              'Esta será la cuenta principal administradora de MiPOS.',
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
            const SizedBox(height: TmSpacing.lg),
            Align(
              alignment: Alignment.centerRight,
              child: ReactiveFormConsumer(
                builder: (context, reactiveForm, child) {
                  return TmButton(
                    label: 'Finalizar',
                    suffixIcon: const Icon(Icons.arrow_forward),
                    width: 180,
                    onPressed: reactiveForm.valid ? onFinalize : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
