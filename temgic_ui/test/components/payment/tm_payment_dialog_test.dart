import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(
    body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child),
  ),
);

const _methods = [
  TmSelectItem(id: 1, name: 'Efectivo', icon: Icons.payments_outlined),
  TmSelectItem(id: 2, name: 'Tarjeta', icon: Icons.credit_card),
];

String _money(num amount) => '\$$amount';

void main() {
  testWidgets('renderiza título, total y métodos', (tester) async {
    await tester.pumpWidget(_wrap(TmPaymentDialog(total: 85000, amountFormatter: _money, methods: _methods)));

    expect(find.text('Pagar'), findsOneWidget);
    expect(find.text('TOTAL A PAGAR'), findsOneWidget);
    expect(find.text('\$85000'), findsOneWidget);
    expect(find.text('Efectivo'), findsOneWidget);
    expect(find.text('Tarjeta'), findsOneWidget);
  });

  testWidgets('requiresAmount controla el campo Recibido', (tester) async {
    await tester.pumpWidget(
      _wrap(TmPaymentDialog(total: 85000, methods: _methods, initialMethodId: 2, requiresAmount: (id) => id == 1)),
    );

    expect(find.text('Recibido'), findsNothing);

    await tester.tap(find.text('Efectivo'));
    await tester.pump();

    expect(find.text('Recibido'), findsOneWidget);
  });

  testWidgets('calcula el cambio con el valor recibido', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmPaymentDialog(
          total: 85000,
          amountFormatter: _money,
          methods: _methods,
          initialMethodId: 1,
          requiresAmount: (id) => id == 1,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '100000');
    await tester.pump();

    expect(find.text('CAMBIO'), findsOneWidget);
    expect(find.text('\$15000'), findsOneWidget);
  });

  testWidgets('confirma solo cuando el pago es válido', (tester) async {
    TmPaymentResult? result;

    await tester.pumpWidget(
      _wrap(
        TmPaymentDialog(
          total: 85000,
          methods: _methods,
          requiresAmount: (id) => id == 1,
          onConfirm: (value) => result = value,
        ),
      ),
    );

    await tester.tap(find.text('Confirmar'));
    await tester.pump();
    expect(result, isNull);

    await tester.tap(find.text('Efectivo'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), '100000');
    await tester.pump();

    await tester.tap(find.text('Confirmar'));
    await tester.pump();

    expect(result, isNotNull);
    expect(result!.total, 85000);
    expect(result!.methodId, 1);
    expect(result!.amountReceived, 100000);
    expect(result!.change, 15000);
  });

  testWidgets('los atajos de efectivo actualizan el recibido', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmPaymentDialog(
          total: 85000,
          amountFormatter: _money,
          methods: _methods,
          initialMethodId: 1,
          requiresAmount: (id) => id == 1,
        ),
      ),
    );

    expect(find.text('Exacto'), findsOneWidget);
    expect(find.text('\$90000'), findsOneWidget);
    expect(find.text('\$100000'), findsOneWidget);

    await tester.tap(find.text('\$100000'));
    await tester.pump();

    expect(find.text('\$15000'), findsOneWidget);
  });

  testWidgets('showKeypad muestra el teclado numérico', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmPaymentDialog(
          total: 85000,
          methods: _methods,
          initialMethodId: 1,
          requiresAmount: (id) => id == 1,
          showKeypad: true,
        ),
      ),
    );

    expect(find.byType(TmNumericKeypad), findsOneWidget);
  });

  testWidgets('con teclado visual el campo Recibido es de solo lectura', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmPaymentDialog(
          total: 85000,
          methods: _methods,
          initialMethodId: 1,
          requiresAmount: (id) => id == 1,
          showKeypad: true,
        ),
      ),
    );

    expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isTrue);
  });

  testWidgets('sin teclado visual el campo Recibido es editable', (tester) async {
    await tester.pumpWidget(
      _wrap(TmPaymentDialog(total: 85000, methods: _methods, initialMethodId: 1, requiresAmount: (id) => id == 1)),
    );

    expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isFalse);
  });

  testWidgets('fillHeight no desborda con teclado en alto acotado', (tester) async {
    await tester.pumpWidget(
      _wrap(
        SizedBox(
          height: 500,
          child: TmPaymentDialog(
            total: 85000,
            methods: _methods,
            initialMethodId: 1,
            requiresAmount: (id) => id == 1,
            showKeypad: true,
            fillHeight: true,
          ),
        ),
      ),
    );

    expect(find.byType(TmNumericKeypad), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fillHeight pega el bloque inferior al bottom', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 500,
            child: TmPaymentDialog(
              total: 85000,
              methods: _methods,
              initialMethodId: 1,
              requiresAmount: (id) => id == 1,
              showKeypad: true,
              fillHeight: true,
            ),
          ),
        ),
      ),
    );

    expect(find.byType(TmNumericKeypad), findsOneWidget);
    expect(tester.getBottomLeft(find.text('Confirmar')).dy, greaterThan(400));
  });

  testWidgets('show() retorna el TmPaymentResult', (tester) async {
    TmPaymentResult? result;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () async {
                  result = await TmPaymentDialog.show(
                    context,
                    total: 100,
                    methods: _methods,
                    initialMethodId: 2,
                    requiresAmount: (id) => id == 1,
                  );
                },
                child: const Text('abrir'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Pagar'), findsOneWidget);

    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();

    expect(result, isNotNull);
    expect(result!.total, 100);
    expect(result!.methodId, 2);
  });

  testWidgets('show() no rompe con el selector en grid', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () => TmPaymentDialog.show(context, total: 100, methods: _methods, initialMethodId: 1),
                child: const Text('abrir'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('TOTAL A PAGAR'), findsOneWidget);
  });
}
