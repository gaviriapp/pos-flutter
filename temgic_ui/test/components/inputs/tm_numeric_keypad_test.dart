import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('emite la tecla presionada', (tester) async {
    String? key;

    await tester.pumpWidget(_wrap(TmNumericKeypad(onKey: (value) => key = value)));

    await tester.tap(find.text('5'));
    await tester.tap(find.text('0'));
    expect(key, '0');
  });

  testWidgets('sin decimal muestra C y dispara onClear', (tester) async {
    var cleared = false;

    await tester.pumpWidget(_wrap(TmNumericKeypad(onClear: () => cleared = true)));

    expect(find.text('.'), findsNothing);
    await tester.tap(find.text('C'));
    expect(cleared, isTrue);
  });

  testWidgets('con decimal muestra el punto y lo emite', (tester) async {
    String? key;

    await tester.pumpWidget(_wrap(TmNumericKeypad(decimal: true, onKey: (value) => key = value)));

    expect(find.text('C'), findsNothing);
    await tester.tap(find.text('.'));
    expect(key, '.');
  });

  testWidgets('dispara onBackspace', (tester) async {
    var backspace = false;

    await tester.pumpWidget(_wrap(TmNumericKeypad(onBackspace: () => backspace = true)));

    await tester.tap(find.byIcon(Icons.backspace_outlined));
    expect(backspace, isTrue);
  });

  testWidgets('deshabilitado no emite', (tester) async {
    String? key;

    await tester.pumpWidget(_wrap(TmNumericKeypad(enabled: false, onKey: (value) => key = value)));

    await tester.tap(find.text('7'));
    expect(key, isNull);
  });
}
