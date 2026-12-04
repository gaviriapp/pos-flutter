import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_business_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_logo_field.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_text_field.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Contenido del paso 1 del registro.
class RegistrationBusinessStep extends StatelessWidget {
  /// Crea el paso.
  const new({
    required this.form,
    required this.logoFile,
    required this.pickingLogo,
    required this.logoError,
    required this.onPickLogo,
    required this.onRemoveLogo,
    required this.onContinue,
    super.key,
  });

  /// Formulario del negocio.
  final FormGroup form;

  /// Logo seleccionado.
  final TmFileItem? logoFile;

  /// Si se está seleccionando el logo.
  final bool pickingLogo;

  /// Error del logo.
  final String? logoError;

  /// Callback para seleccionar el logo.
  final VoidCallback onPickLogo;

  /// Callback para quitar el logo.
  final VoidCallback onRemoveLogo;

  /// Callback para continuar al paso 2.
  final VoidCallback onContinue;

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
              'Información del negocio',
              style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
            const SizedBox(height: TmSpacing.xxs),
            Text(
              'Registra los datos generales de tu restaurante.',
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
            const SizedBox(height: TmSpacing.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RegistrationTextField(
                    label: 'Nombre comercial',
                    required: true,
                    formControlName: RegistrationBusinessFormController.commercialNameControl,
                    hint: 'Ej. Restaurante El Sabor',
                    textInputAction: TextInputAction.next,
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre comercial.'},
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                const Expanded(
                  child: RegistrationTextField(
                    label: 'Razón social',
                    formControlName: RegistrationBusinessFormController.legalNameControl,
                    hint: 'Ej. El Sabor SAS',
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: RegistrationTextField(
                    label: 'NIT / Identificación fiscal',
                    formControlName: RegistrationBusinessFormController.taxIdControl,
                    hint: 'Ej. 900123456-7',
                    textInputAction: TextInputAction.next,
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: RegistrationTextField(
                    label: 'Correo electrónico',
                    required: true,
                    formControlName: RegistrationBusinessFormController.emailControl,
                    hint: 'Ej. contacto@elsabor.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Ingresa el correo electrónico.',
                      ValidationMessage.email: (_) => 'Ingresa un correo electrónico válido.',
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.lg),
            Text('Logo del negocio', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
            const SizedBox(height: TmSpacing.xs),
            RegistrationLogoField(
              file: logoFile,
              picking: pickingLogo,
              onPick: onPickLogo,
              onRemove: onRemoveLogo,
              errorText: logoError,
            ),
            const SizedBox(height: TmSpacing.lg),
            Align(
              alignment: Alignment.centerRight,
              child: ReactiveFormConsumer(
                builder: (context, reactiveForm, child) {
                  return TmButton(
                    label: 'Continuar',
                    suffixIcon: const Icon(Icons.arrow_forward),
                    width: 180,
                    onPressed: reactiveForm.valid ? onContinue : null,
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
