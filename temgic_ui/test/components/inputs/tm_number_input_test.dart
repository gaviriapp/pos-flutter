import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('rechaza caracteres no numéricos', (tester) async {
    await tester.pumpWidget(_wrap(const TmNumberInput()));

    await tester.enterText(find.byType(TextField), '12');
    expect(find.text('12'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '12a');
    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('rechaza decimales cuando allowDecimals es false', (tester) async {
    await tester.pumpWidget(_wrap(const TmNumberInput()));

    await tester.enterText(find.byType(TextField), '1.5');
    expect(find.text('1.5'), findsNothing);
  });

  testWidgets('permite decimales y negativos cuando se habilita', (tester) async {
    await tester.pumpWidget(_wrap(const TmNumberInput(allowDecimals: true, allowNegative: true)));

    await tester.enterText(find.byType(TextField), '-12.5');
    expect(find.text('-12.5'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '-12.5.6');
    expect(find.text('-12.5'), findsOneWidget);
  });

  testWidgets('binding reactive con FormControl<int>', (tester) async {
    final control = FormControl<int>(value: 5);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: TmNumberInput(formControl: control)),
      ),
    );

    expect(find.text('5'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '10');
    expect(control.value, 10);
  });

  testWidgets('binding reactive con formControlName en FormGroup', (tester) async {
    final form = FormGroup({
      'price': FormControl<int>(validators: [Validators.required, Validators.min(1)]),
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: TmNumberInput(formControlName: 'price'),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '17000');

    expect(form.control('price').value, 17000);
    expect(find.text('17000'), findsOneWidget);
  });
}
