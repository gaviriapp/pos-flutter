import 'dart:async';

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/sales/presentation/forms/additional_fees/forms.dart';
import 'package:temgic_pos/features/sales/presentation/models/additional_fees/additional_fees_config_data.dart';
import 'package:temgic_pos/features/sales/presentation/models/additional_fees/mock_additional_fees_config.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Configuración de cobros adicionales del POS.
class AdditionalFeesConfigView extends StatefulWidget {
  /// Crea la vista.
  const new({super.key});

  @override
  State<AdditionalFeesConfigView> createState() => _AdditionalFeesConfigViewState();
}

class _AdditionalFeesConfigViewState extends State<AdditionalFeesConfigView> {
  late final FormGroup _form;
  StreamSubscription<dynamic>? _packagingSubscription;
  StreamSubscription<dynamic>? _deliverySubscription;
  AdditionalFeesConfigData _savedConfig = mockAdditionalFeesConfig;

  @override
  void initState() {
    super.initState();
    _form = AdditionalFeesFormController.build(config: _savedConfig);
    _syncPackagingEnabled();
    _syncDeliveryEnabled();
    _packagingSubscription = _form
        .control(AdditionalFeesFormController.packagingEnabledControl)
        .valueChanges
        .listen((_) => _syncPackagingEnabled());
    _deliverySubscription = _form
        .control(AdditionalFeesFormController.deliveryEnabledControl)
        .valueChanges
        .listen((_) => _syncDeliveryEnabled());
  }

  @override
  void dispose() {
    unawaited(_packagingSubscription?.cancel());
    unawaited(_deliverySubscription?.cancel());
    _form.dispose();
    super.dispose();
  }

  void _syncPackagingEnabled() {
    final enabled = _form.control(AdditionalFeesFormController.packagingEnabledControl).value as bool? ?? true;
    final fee = _form.control(AdditionalFeesFormController.packagingFeeControl);
    final mode = _form.control(AdditionalFeesFormController.packagingModeControl);
    if (enabled) {
      fee.markAsEnabled();
      mode.markAsEnabled();
    } else {
      fee.markAsDisabled();
      mode.markAsDisabled();
    }
  }

  void _syncDeliveryEnabled() {
    final enabled = _form.control(AdditionalFeesFormController.deliveryEnabledControl).value as bool? ?? true;
    final fee = _form.control(AdditionalFeesFormController.deliveryFeeControl);
    final adjustment = _form.control(AdditionalFeesFormController.allowDeliveryAdjustmentControl);
    if (enabled) {
      fee.markAsEnabled();
      adjustment.markAsEnabled();
    } else {
      adjustment.value = false;
      fee.markAsDisabled();
      adjustment.markAsDisabled();
    }
  }

  void _discard() {
    _form.reset(
      value: <String, Object?>{
        AdditionalFeesFormController.packagingEnabledControl: _savedConfig.packagingEnabled,
        AdditionalFeesFormController.packagingFeeControl: _savedConfig.packagingFee,
        AdditionalFeesFormController.packagingModeControl: _savedConfig.packagingMode,
        AdditionalFeesFormController.deliveryEnabledControl: _savedConfig.deliveryEnabled,
        AdditionalFeesFormController.deliveryFeeControl: _savedConfig.deliveryFee,
        AdditionalFeesFormController.allowDeliveryAdjustmentControl: _savedConfig.allowDeliveryAdjustment,
      },
    );
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cambios descartados.')));
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = AdditionalFeesFormMapper.fromForm(_form);
    if (params == null) {
      return;
    }

    setState(() {
      _savedConfig = AdditionalFeesConfigData(
        packagingEnabled: params.packagingEnabled,
        packagingFee: params.packagingFee,
        packagingMode: params.packagingMode,
        deliveryEnabled: params.deliveryEnabled,
        deliveryFee: params.deliveryFee,
        allowDeliveryAdjustment: params.allowDeliveryAdjustment,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cobros adicionales guardados.')));
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ReactiveForm(
      formGroup: _form,
      child: ContentPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _AdditionalFeesHeader(),
            Divider(height: TmSpacing.lg, color: colors.divider),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _PackagingBlock(),
                    Divider(height: TmSpacing.xl, color: colors.divider),
                    const _DeliveryBlock(),
                  ],
                ),
              ),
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

class _AdditionalFeesHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Cobros adicionales',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'Define los valores sugeridos para empaques y domicilios.',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}

class _PackagingBlock extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FeesBlockHeader(
          title: 'Empaques',
          description: 'Aplica un cobro cuando el pedido requiere empaque.',
          controlName: AdditionalFeesFormController.packagingEnabledControl,
        ),
        const SizedBox(height: TmSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TmNumberInput(
                formControlName: AdditionalFeesFormController.packagingFeeControl,
                labelText: 'Valor del empaque',
                hintText: '0',
                prefixIcon: const _CurrencyPrefix(),
                validationMessages: {
                  ValidationMessage.required: (_) => 'Ingresa el valor del empaque.',
                  ValidationMessage.min: (_) => 'El valor no puede ser negativo.',
                },
              ),
            ),
            const SizedBox(width: TmSpacing.md),
            Expanded(
              child: TmRadioGroup(
                formControlName: AdditionalFeesFormController.packagingModeControl,
                labelText: 'Forma de cobro',
                orientation: Axis.horizontal,
                options: const [
                  TmSelectItem(id: AdditionalFeesFormController.packagingModePerOrder, name: 'Por pedido'),
                  TmSelectItem(id: AdditionalFeesFormController.packagingModePerUnit, name: 'Por unidad para llevar'),
                ],
                helperText: 'Se cobra por cada unidad marcada para llevar.',
                validationMessages: {ValidationMessage.required: (_) => 'Selecciona una forma de cobro.'},
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DeliveryBlock extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FeesBlockHeader(
          title: 'Domicilio',
          description: 'Sugiere un valor al seleccionar un pedido a domicilio.',
          controlName: AdditionalFeesFormController.deliveryEnabledControl,
        ),
        const SizedBox(height: TmSpacing.md),
        Row(
          children: [
            Expanded(
              child: TmNumberInput(
                formControlName: AdditionalFeesFormController.deliveryFeeControl,
                labelText: 'Valor predeterminado',
                hintText: '0',
                prefixIcon: const _CurrencyPrefix(),
                validationMessages: {
                  ValidationMessage.required: (_) => 'Ingresa el valor del domicilio.',
                  ValidationMessage.min: (_) => 'El valor no puede ser negativo.',
                },
              ),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: TmSpacing.md),
        const TmCheckbox(
          formControlName: AdditionalFeesFormController.allowDeliveryAdjustmentControl,
          label: 'Permitir ajustar el valor en cada pedido',
        ),
      ],
    );
  }
}

class _FeesBlockHeader extends StatelessWidget {
  const new({required this.title, required this.description, required this.controlName});

  final String title;
  final String description;
  final String controlName;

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
                title,
                style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(description, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        TmSwitch(formControlName: controlName),
      ],
    );
  }
}

class _CurrencyPrefix extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return SizedBox(
      width: 40,
      child: Center(
        child: Text(r'$', style: tm.textTheme.bodyRegular.copyWith(color: tm.colors.textSecondary)),
      ),
    );
  }
}
