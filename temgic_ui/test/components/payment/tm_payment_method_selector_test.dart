import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _items = [
  TmSelectItem(id: 1, name: 'Efectivo', icon: Icons.payments_outlined),
  TmSelectItem(id: 2, name: 'Tarjeta', icon: Icons.credit_card),
  TmSelectItem(id: 3, name: 'Transferencia', icon: Icons.swap_horiz),
  TmSelectItem(id: 4, name: 'Crédito', enabled: false),
];

void main() {
  testWidgets('selecciona en modo plano y devuelve el id', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmPaymentMethodSelector(items: _items, value: 1, onChanged: (id) => changed = id)));

    await tester.tap(find.text('Tarjeta'));
    expect(changed, 2);
  });

  testWidgets('no selecciona opciones deshabilitadas', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmPaymentMethodSelector(items: _items, value: 1, onChanged: (id) => changed = id)));

    await tester.tap(find.text('Crédito'));
    expect(changed, isNull);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(_wrap(TmPaymentMethodSelector(items: _items, formControl: control)));

    await tester.tap(find.text('Tarjeta'));
    await tester.pump();

    expect(control.value, 2);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(
      _wrap(
        TmPaymentMethodSelector(
          labelText: 'Método de pago',
          items: _items,
          formControl: control,
          validationMessages: {ValidationMessage.required: (_) => 'Selecciona un método'},
        ),
      ),
    );

    expect(find.text('Selecciona un método'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Selecciona un método'), findsOneWidget);
  });

  testWidgets('respeta el estado disabled del control', (tester) async {
    final control = FormControl<int>(value: 1, disabled: true);

    await tester.pumpWidget(_wrap(TmPaymentMethodSelector(items: _items, formControl: control)));

    final card = tester.widget<TmCard>(find.byType(TmCard).first);
    expect(card.onTap, isNull);
  });

  testWidgets('layout grid renderiza los métodos sin viewport', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmPaymentMethodSelector(items: _items, value: 1, layout: TmPaymentMethodLayout.grid)),
    );

    expect(find.byType(GridView), findsNothing);
    expect(find.byType(TmPaymentMethodTile), findsNWidgets(_items.length));
  });

  testWidgets('layout wrap usa Wrap', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmPaymentMethodSelector(items: _items, value: 1, layout: TmPaymentMethodLayout.wrap)),
    );

    expect(find.byType(Wrap), findsOneWidget);
  });

  testWidgets('layout grid es intrinsic-safe (dentro de IntrinsicWidth)', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: IntrinsicWidth(
              child: TmPaymentMethodSelector(items: _items, value: 1, layout: TmPaymentMethodLayout.grid),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(TmPaymentMethodTile), findsNWidgets(_items.length));
  });
}
