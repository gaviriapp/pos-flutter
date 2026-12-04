import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('usa configuración multilínea por defecto', (tester) async {
    await tester.pumpWidget(_wrap(const TmTextArea()));

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.minLines, 3);
    expect(textField.maxLines, 6);
    expect(textField.keyboardType, TextInputType.multiline);
    expect(textField.textInputAction, TextInputAction.newline);
  });

  testWidgets('respeta minLines y maxLines personalizados', (tester) async {
    await tester.pumpWidget(_wrap(const TmTextArea(minLines: 2, maxLines: 8)));

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.minLines, 2);
    expect(textField.maxLines, 8);
  });

  testWidgets('muestra contador con showCounter y maxLength', (tester) async {
    await tester.pumpWidget(_wrap(const TmTextArea(maxLength: 100, showCounter: true)));

    expect(find.text('0/100'), findsOneWidget);
  });
}
