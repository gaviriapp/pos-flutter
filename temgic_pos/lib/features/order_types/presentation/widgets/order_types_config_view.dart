import 'dart:async';

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/order_types/presentation/forms/forms.dart';
import 'package:temgic_pos/features/order_types/presentation/models/mock_order_types_config.dart';
import 'package:temgic_pos/features/order_types/presentation/models/order_types_config_data.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Configuración de los tipos de pedido del POS.
class OrderTypesConfigView extends StatefulWidget {
  /// Crea la vista.
  const new({super.key});

  @override
  State<OrderTypesConfigView> createState() => _OrderTypesConfigViewState();
}

class _OrderTypesConfigViewState extends State<OrderTypesConfigView> {
  late final FormGroup _form;
  StreamSubscription<dynamic>? _inLocalSubscription;
  OrderTypesConfigData _savedConfig = mockOrderTypesConfig;

  @override
  void initState() {
    super.initState();
    _form = OrderTypesFormController.build(config: _savedConfig);
    _syncUseTablesEnabled();
    _inLocalSubscription = _form.control(OrderTypesFormController.inLocalControl).valueChanges.listen((_) {
      _syncUseTablesEnabled();
    });
  }

  @override
  void dispose() {
    unawaited(_inLocalSubscription?.cancel());
    _form.dispose();
    super.dispose();
  }

  void _syncUseTablesEnabled() {
    final inLocal = _form.control(OrderTypesFormController.inLocalControl).value as bool? ?? true;
    final useTables = _form.control(OrderTypesFormController.useTablesControl);
    if (inLocal) {
      useTables.markAsEnabled();
    } else {
      useTables
        ..value = false
        ..markAsDisabled();
    }
  }

  void _discard() {
    _form.reset(
      value: <String, Object?>{
        OrderTypesFormController.inLocalControl: _savedConfig.inLocal,
        OrderTypesFormController.useTablesControl: _savedConfig.useTables,
        OrderTypesFormController.takeawayControl: _savedConfig.takeaway,
        OrderTypesFormController.deliveryControl: _savedConfig.delivery,
      },
    );
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cambios descartados.')));
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = OrderTypesFormMapper.fromForm(_form);
    setState(() {
      _savedConfig = OrderTypesConfigData(
        inLocal: params.inLocal,
        useTables: params.useTables,
        takeaway: params.takeaway,
        delivery: params.delivery,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tipos de pedido guardados.')));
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
            const _OrderTypesHeader(),
            Divider(height: TmSpacing.lg, color: colors.divider),
            const Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: TmSpacing.lg),
                      child: _OrderTypeOption(
                        title: 'En local',
                        description: 'Para consumir en el establecimiento.',
                        controlName: OrderTypesFormController.inLocalControl,
                      ),
                    ),
                    _IndentedDivider(indent: TmSpacing.lg),
                    Padding(
                      padding: EdgeInsets.only(left: TmSpacing.lg * 2),
                      child: _OrderTypeOption(
                        title: 'Usar mesas',
                        description: 'Asigna los pedidos a una mesa.',
                        controlName: OrderTypesFormController.useTablesControl,
                      ),
                    ),
                    _IndentedDivider(indent: TmSpacing.lg * 2),
                    Padding(
                      padding: EdgeInsets.only(left: TmSpacing.lg),
                      child: _OrderTypeOption(
                        title: 'Para llevar',
                        description: 'Permite pedidos para recoger o llevar.',
                        controlName: OrderTypesFormController.takeawayControl,
                      ),
                    ),
                    _IndentedDivider(indent: TmSpacing.lg),
                    Padding(
                      padding: EdgeInsets.only(left: TmSpacing.lg),
                      child: _OrderTypeOption(
                        title: 'Domicilio',
                        description: 'Permite pedidos con entrega a domicilio.',
                        controlName: OrderTypesFormController.deliveryControl,
                      ),
                    ),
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

class _OrderTypesHeader extends StatelessWidget {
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
          'Tipos de pedido',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'Activa las formas de atención que ofrece tu restaurante.',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}

class _IndentedDivider extends StatelessWidget {
  const new({required this.indent});

  final double indent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Divider(height: TmSpacing.lg, color: TmTheme.of(context).colors.divider),
    );
  }
}

class _OrderTypeOption extends StatelessWidget {
  const new({required this.title, required this.description, required this.controlName});

  final String title;
  final String description;
  final String controlName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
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
