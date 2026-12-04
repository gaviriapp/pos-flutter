import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('renderiza label, hint y helper', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmInput(labelText: 'Email', hintText: 'Ingrese su email', helperText: 'Texto de soporte')),
    );

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Ingrese su email'), findsOneWidget);
    expect(find.text('Texto de soporte'), findsOneWidget);
  });

  testWidgets('muestra el error y respeta enabled', (tester) async {
    await tester.pumpWidget(_wrap(const TmInput(errorText: 'Campo requerido')));
    expect(find.text('Campo requerido'), findsOneWidget);

    await tester.pumpWidget(_wrap(const TmInput(hintText: 'Hint', enabled: false)));
    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.enabled, isFalse);
  });

  testWidgets('respeta readOnly', (tester) async {
    await tester.pumpWidget(_wrap(const TmInput(readOnly: true)));

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.readOnly, isTrue);
  });

  testWidgets('notifica cambios y envío', (tester) async {
    String? changed;
    String? submitted;

    await tester.pumpWidget(
      _wrap(
        TmInput(
          textInputAction: TextInputAction.done,
          onChanged: (value) => changed = value,
          onSubmitted: (value) => submitted = value,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'hola');
    expect(changed, 'hola');

    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(submitted, 'hola');
  });

  testWidgets('muestra contador con showCounter y maxLength', (tester) async {
    await tester.pumpWidget(_wrap(const TmInput(maxLength: 10, showCounter: true)));

    expect(find.text('0/10'), findsOneWidget);
  });
}
