import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza leading, title, subtitle y trailing', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmListTile(
          leading: Icon(Icons.storefront_outlined),
          title: 'Tienda Centro',
          subtitle: 'Abierta hasta las 8:00 PM',
          trailing: Icon(Icons.chevron_right),
        ),
      ),
    );

    expect(find.text('Tienda Centro'), findsOneWidget);
    expect(find.text('Abierta hasta las 8:00 PM'), findsOneWidget);
    expect(find.byIcon(Icons.storefront_outlined), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('onTap dispara el callback', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmListTile(title: 'Tienda', onTap: () => tapped++)));

    await tester.tap(find.text('Tienda'));
    expect(tapped, 1);
  });

  testWidgets('selected usa el tinte primarySubtle', (tester) async {
    await tester.pumpWidget(_wrap(const TmListTile(title: 'Tienda', selected: true)));

    final material = tester.widget<Material>(
      find.descendant(of: find.byType(TmListTile), matching: find.byType(Material)).first,
    );
    expect(material.color, TmColorScheme.light().primarySubtle);
  });

  testWidgets('showDivider agrega el divisor', (tester) async {
    await tester.pumpWidget(_wrap(const TmListTile(title: 'Tienda')));
    expect(find.byType(Divider), findsNothing);

    await tester.pumpWidget(_wrap(const TmListTile(title: 'Tienda', showDivider: true)));
    expect(find.byType(Divider), findsOneWidget);
  });
}
