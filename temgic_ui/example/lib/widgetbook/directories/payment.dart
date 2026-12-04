import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

const _paymentMethods = [
  TmSelectItem(
    id: 1,
    name: 'Efectivo',
    subtitle: 'Pago en caja',
    icon: Icons.payments_outlined,
  ),
  TmSelectItem(
    id: 2,
    name: 'Tarjeta',
    subtitle: 'Crédito / débito',
    icon: Icons.credit_card,
  ),
  TmSelectItem(
    id: 3,
    name: 'Transferencia',
    subtitle: 'Bancos y billeteras',
    icon: Icons.swap_horiz,
  ),
  TmSelectItem(
    id: 4,
    name: 'Crédito cliente',
    subtitle: 'No disponible',
    icon: Icons.account_balance_wallet_outlined,
    enabled: false,
  ),
];

final paymentDirectory = WidgetbookComponent(
  name: 'Payment',
  useCases: [
    WidgetbookUseCase(
      name: 'Payment Method Tile',
      builder: (context) {
        final selected = context.knobs.boolean(
          label: 'Selected',
          initialValue: true,
        );
        final withSubtitle = context.knobs.boolean(
          label: 'Subtitle',
          initialValue: true,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _Preview(
          child: TmPaymentMethodTile(
            item: TmSelectItem(
              id: 1,
              name: 'Efectivo',
              subtitle: withSubtitle ? 'Pago en caja' : null,
              icon: Icons.payments_outlined,
            ),
            selected: selected,
            enabled: enabled,
            onTap: () {},
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Payment Method Selector',
      builder: (context) {
        final layout = context.knobs.object.dropdown(
          label: 'Layout',
          options: TmPaymentMethodLayout.values,
          initialOption: TmPaymentMethodLayout.column,
          labelBuilder: (value) => switch (value) {
            TmPaymentMethodLayout.column => 'Column',
            TmPaymentMethodLayout.wrap => 'Wrap',
            TmPaymentMethodLayout.grid => 'Grid',
          },
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _Preview(
          child: _PaymentSelectorDemo(layout: layout, enabled: enabled),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Payment Summary',
      builder: (context) {
        final showTotal = context.knobs.boolean(
          label: 'Total',
          initialValue: true,
        );

        return _Preview(
          child: TmPaymentSummary(
            rows: const [
              TmTicketSummaryRow(label: 'Total', value: '\$19.04'),
              TmTicketSummaryRow(label: 'Recibido', value: '\$20.00'),
              TmTicketSummaryRow(
                label: 'Descuento',
                value: '-\$1.00',
                variant: TmTicketSummaryRowVariant.discount,
              ),
            ],
            totalLabel: 'Cambio',
            totalValue: showTotal ? '\$0.96' : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Payment Dialog (embedded)',
      builder: (context) {
        final requiresAmount = context.knobs.boolean(
          label: 'Requires amount',
          initialValue: true,
        );
        final showKeypad = context.knobs.boolean(
          label: 'Keypad',
          initialValue: false,
        );

        return _Preview(
          child: _PaymentDialogDemo(
            requiresAmount: requiresAmount,
            showKeypad: showKeypad,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Payment Dialog (show)',
      builder: (context) => _Preview(child: const _PaymentDialogShowDemo()),
    ),
  ],
);

class _PaymentSelectorDemo extends StatefulWidget {
  const _PaymentSelectorDemo({required this.layout, required this.enabled});

  final TmPaymentMethodLayout layout;
  final bool enabled;

  @override
  State<_PaymentSelectorDemo> createState() => _PaymentSelectorDemoState();
}

class _PaymentSelectorDemoState extends State<_PaymentSelectorDemo> {
  int? _value = 1;

  @override
  Widget build(BuildContext context) {
    return TmPaymentMethodSelector(
      labelText: 'Método de pago',
      layout: widget.layout,
      enabled: widget.enabled,
      items: _paymentMethods,
      value: _value,
      onChanged: (id) => setState(() => _value = id),
    );
  }
}

class _PaymentDialogDemo extends StatefulWidget {
  const _PaymentDialogDemo({
    required this.requiresAmount,
    required this.showKeypad,
  });

  final bool requiresAmount;
  final bool showKeypad;

  @override
  State<_PaymentDialogDemo> createState() => _PaymentDialogDemoState();
}

class _PaymentDialogDemoState extends State<_PaymentDialogDemo> {
  TmPaymentResult? _result;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: TmPaymentDialog(
            total: 85000,
            amountFormatter: _money,
            methods: _paymentMethods,
            initialMethodId: 1,
            requiresAmount: widget.requiresAmount ? (id) => id == 1 : null,
            showKeypad: widget.showKeypad,
            fillHeight: true,
            onConfirm: (result) => setState(() => _result = result),
            onCancel: () {},
          ),
        ),
        if (_result != null) ...[
          const SizedBox(height: TmSpacing.md),
          Text(
            'Resultado: método ${_result!.methodId} · recibido ${_result!.amountReceived} · cambio ${_result!.change}',
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
        ],
      ],
    );
  }
}

class _PaymentDialogShowDemo extends StatefulWidget {
  const _PaymentDialogShowDemo();

  @override
  State<_PaymentDialogShowDemo> createState() => _PaymentDialogShowDemoState();
}

class _PaymentDialogShowDemoState extends State<_PaymentDialogShowDemo> {
  TmPaymentResult? _result;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TmButton(
          label: 'Abrir pago',
          onPressed: () async {
            final result = await TmPaymentDialog.show(
              context,
              total: 85000,
              amountFormatter: _money,
              methods: _paymentMethods,
              initialMethodId: 1,
              requiresAmount: (id) => id == 1,
            );
            if (mounted) {
              setState(() => _result = result);
            }
          },
        ),
        if (_result != null) ...[
          const SizedBox(height: TmSpacing.md),
          Text(
            'Resultado: método ${_result!.methodId} · cambio ${_result!.change}',
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
        ],
      ],
    );
  }
}

String _money(num amount) => '\$$amount';

class _Preview extends StatelessWidget {
  const _Preview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          child: child,
        ),
      ),
    );
  }
}
