import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('inicia oculto y el toggle muestra el texto', (tester) async {
    await tester.pumpWidget(_wrap(const TmPasswordInput(labelText: 'Contraseña')));

    EditableText editableText() => tester.widget<EditableText>(find.byType(EditableText));

    expect(editableText().obscureText, isTrue);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    expect(editableText().obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('no permite el toggle si está deshabilitado', (tester) async {
    await tester.pumpWidget(_wrap(const TmPasswordInput(enabled: false)));

    final iconButton = tester.widget<IconButton>(find.byType(IconButton));
    expect(iconButton.onPressed, isNull);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<String>(value: 'secreto');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: TmPasswordInput(formControl: control)),
      ),
    );

    expect(find.text('secreto'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'otro-secreto');
    expect(control.value, 'otro-secreto');
  });
}
