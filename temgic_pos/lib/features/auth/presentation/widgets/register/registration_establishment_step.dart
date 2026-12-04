import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_establishment_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/models/register/mock_registration_locations.dart';
import 'package:temgic_pos/features/auth/presentation/models/register/registration_operation_modality.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_dropdown_field.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_text_field.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_toggle_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Contenido del paso 2 del registro.
class RegistrationEstablishmentStep extends StatelessWidget {
  /// Crea el paso.
  const new({required this.form, required this.onContinue, super.key});

  /// Formulario del establecimiento.
  final FormGroup form;

  /// Callback para continuar al paso 3.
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
              'Información del establecimiento',
              style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
            const SizedBox(height: TmSpacing.xxs),
            Text(
              'Configura la primera sede de tu negocio.',
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
            const SizedBox(height: TmSpacing.lg),
            RegistrationTextField(
              label: 'Nombre del establecimiento',
              required: true,
              formControlName: RegistrationEstablishmentFormController.establishmentNameControl,
              hint: 'Ej. Sede Principal',
              textInputAction: TextInputAction.next,
              validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre del establecimiento.'},
            ),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RegistrationDropdownField(
                    label: 'Departamento',
                    formControlName: RegistrationEstablishmentFormController.departmentControl,
                    hint: 'Selecciona un departamento',
                    items: [
                      for (final department in registrationDepartments)
                        TmSelectItem(id: department.id, name: department.name),
                    ],
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: ReactiveFormConsumer(
                    builder: (context, reactiveForm, child) {
                      final departmentId =
                          reactiveForm.control(RegistrationEstablishmentFormController.departmentControl).value as int?;
                      final department = findRegistrationDepartment(departmentId);

                      return RegistrationDropdownField(
                        label: 'Municipio',
                        formControlName: RegistrationEstablishmentFormController.municipalityControl,
                        hint: 'Selecciona un municipio',
                        items: [
                          if (department != null)
                            for (final municipality in department.municipalities)
                              TmSelectItem(id: municipality.id, name: municipality.name),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RegistrationTextField(
                    label: 'Dirección',
                    formControlName: RegistrationEstablishmentFormController.addressControl,
                    hint: 'Ej. Carrera 43A # 10-30',
                    textInputAction: TextInputAction.next,
                  ),
                ),
                SizedBox(width: TmSpacing.md),
                Expanded(
                  child: RegistrationTextField(
                    label: 'Teléfono',
                    formControlName: RegistrationEstablishmentFormController.phoneControl,
                    hint: 'Ej. 310 123 4567',
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ],
            ),
            const SizedBox(height: TmSpacing.md),
            RegistrationDropdownField(
              label: 'Modalidad de operación',
              required: true,
              formControlName: RegistrationEstablishmentFormController.operationModalityControl,
              hint: 'Selecciona una modalidad',
              items: [
                for (final modality in RegistrationOperationModality.values)
                  TmSelectItem(id: modality.id, name: modality.label),
              ],
              validationMessages: {ValidationMessage.required: (_) => 'Selecciona una modalidad de operación.'},
            ),
            const SizedBox(height: TmSpacing.lg),
            const Row(
              children: [
                Expanded(
                  child: RegistrationToggleCard(
                    title: 'Manejo de mesas',
                    description: 'Gestiona mesas y cuentas abiertas.',
                    formControlName: RegistrationEstablishmentFormController.tableManagementControl,
                  ),
                ),
                SizedBox(width: TmSpacing.md),
                Expanded(
                  child: RegistrationToggleCard(
                    title: 'Manejo de inventario',
                    description: 'Controla las existencias de tus productos.',
                    formControlName: RegistrationEstablishmentFormController.inventoryManagementControl,
                  ),
                ),
              ],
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
