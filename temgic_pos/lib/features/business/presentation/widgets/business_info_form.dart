import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/business/presentation/forms/forms.dart';
import 'package:temgic_pos/features/business/presentation/models/business_info_data.dart';
import 'package:temgic_pos/features/business/presentation/widgets/business_logo_field.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Formulario de datos del negocio.
class BusinessInfoForm extends StatefulWidget {
  /// Crea el formulario.
  const new({
    required this.business,
    required this.cities,
    required this.onDiscardChanges,
    required this.onSaveBusinessData,
    super.key,
  });

  /// Datos iniciales del negocio.
  final BusinessInfoData business;

  /// Ciudades disponibles.
  final List<String> cities;

  /// Callback al descartar cambios.
  final VoidCallback onDiscardChanges;

  /// Callback al guardar los datos.
  final ValueChanged<BusinessInfoParams> onSaveBusinessData;

  @override
  State<BusinessInfoForm> createState() => _BusinessInfoFormState();
}

class _BusinessInfoFormState extends State<BusinessInfoForm> {
  late final FormGroup _form;
  Uint8List? _logo;
  bool _pickingLogo = false;

  List<TmSelectItem> get _cityItems => [
    for (var index = 0; index < widget.cities.length; index++) TmSelectItem(id: index + 1, name: widget.cities[index]),
  ];

  @override
  void initState() {
    super.initState();
    _form = BusinessInfoFormController.build(cities: widget.cities, business: widget.business);
    _logo = widget.business.logo;
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _discard() {
    _form.reset(
      value: <String, Object?>{
        BusinessInfoFormController.nameControl: widget.business.name,
        BusinessInfoFormController.phoneControl: widget.business.phone,
        BusinessInfoFormController.emailControl: widget.business.email,
        BusinessInfoFormController.addressControl: widget.business.address,
        BusinessInfoFormController.cityControl: BusinessInfoFormController.cityOptionId(
          widget.cities,
          widget.business.city,
        ),
      },
    );
    setState(() => _logo = widget.business.logo);
    widget.onDiscardChanges();
  }

  Future<void> _pickLogo() async {
    if (_pickingLogo) {
      return;
    }
    setState(() => _pickingLogo = true);

    try {
      final files = await TmFilePickerService.pickFiles(allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp']);
      if (!mounted || files.isEmpty) {
        return;
      }

      final bytes = files.first.bytes;
      if (bytes == null) {
        return;
      }
      setState(() => _logo = bytes);
    } finally {
      if (mounted) {
        setState(() => _pickingLogo = false);
      }
    }
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = BusinessInfoFormMapper.fromForm(_form, cities: widget.cities, logo: _logo);
    if (params == null) {
      return;
    }

    widget.onSaveBusinessData(params);
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ReactiveForm(
      formGroup: _form,
      child: ContentPanel(
        padding: const EdgeInsets.all(TmSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _SectionTitle(title: 'Identidad del negocio'),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BusinessLogoField(logo: _logo, uploading: _pickingLogo, onUpload: _pickLogo),
                const SizedBox(width: TmSpacing.lg),
                Expanded(
                  child: TmInput<String>(
                    formControlName: BusinessInfoFormController.nameControl,
                    labelText: 'Nombre comercial',
                    hintText: 'Ej. La Esquina',
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre comercial.'},
                  ),
                ),
              ],
            ),
            Divider(height: TmSpacing.xl, color: colors.divider),
            const _SectionTitle(title: 'Contacto y ubicación'),
            const SizedBox(height: TmSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TmInput<String>(
                    formControlName: BusinessInfoFormController.phoneControl,
                    labelText: 'Teléfono',
                    hintText: '300 123 4567',
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa el teléfono.'},
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmInput<String>(
                    formControlName: BusinessInfoFormController.emailControl,
                    labelText: 'Correo electrónico',
                    hintText: 'contacto@example.com',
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
                  child: TmInput<String>(
                    formControlName: BusinessInfoFormController.addressControl,
                    labelText: 'Dirección',
                    hintText: 'Calle 10 # 15-20',
                    validationMessages: {ValidationMessage.required: (_) => 'Ingresa la dirección.'},
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmDropdown(
                    formControlName: BusinessInfoFormController.cityControl,
                    labelText: 'Ciudad o municipio',
                    hint: 'Selecciona una ciudad',
                    items: _cityItems,
                    validationMessages: {ValidationMessage.required: (_) => 'Selecciona una ciudad o municipio.'},
                  ),
                ),
              ],
            ),
            Divider(height: TmSpacing.xl, color: colors.divider),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: TmSpacing.md,
              runSpacing: TmSpacing.sm,
              children: [
                TmButton(label: 'Descartar cambios', variant: TmButtonVariant.outlined, onPressed: _discard),
                ReactiveFormConsumer(
                  builder: (context, form, child) {
                    return TmButton(label: 'Guardar cambios', onPressed: form.valid ? _save : null);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const new({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(
      title,
      style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: tm.colors.textPrimary),
    );
  }
}
