import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(body: Center(child: child)),
  );
}

const _item = TmSelectItem(id: 1, name: 'Efectivo', subtitle: 'Pago en caja', icon: Icons.payments_outlined);

void main() {
  testWidgets('muestra nombre, subtítulo e ícono', (tester) async {
    await tester.pumpWidget(_wrap(const TmPaymentMethodTile(item: _item)));

    expect(find.text('Efectivo'), findsOneWidget);
    expect(find.text('Pago en caja'), findsOneWidget);
    expect(find.byIcon(Icons.payments_outlined), findsOneWidget);
  });

  testWidgets('seleccionado muestra el check', (tester) async {
    await tester.pumpWidget(_wrap(const TmPaymentMethodTile(item: _item, selected: true)));

    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('onTap dispara', (tester) async {
    var tapped = false;

    await tester.pumpWidget(_wrap(TmPaymentMethodTile(item: _item, onTap: () => tapped = true)));

    await tester.tap(find.text('Efectivo'));
    expect(tapped, isTrue);
  });

  testWidgets('deshabilitado no dispara onTap', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      _wrap(
        TmPaymentMethodTile(
          item: const TmSelectItem(id: 4, name: 'Crédito', enabled: false),
          onTap: () => tapped = true,
        ),
      ),
    );

    await tester.tap(find.text('Crédito'));
    expect(tapped, isFalse);
  });

  testWidgets('el check usa el color primario del tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary));

    await tester.pumpWidget(_wrap(const TmPaymentMethodTile(item: _item, selected: true), theme: theme));

    final icon = tester.widget<Icon>(find.byIcon(Icons.check_circle));
    expect(icon.color, customPrimary);
  });
}
