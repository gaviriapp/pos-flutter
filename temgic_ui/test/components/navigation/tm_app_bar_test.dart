import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _host(PreferredSizeWidget appBar) {
  return MaterialApp(
    home: Scaffold(appBar: appBar, body: const SizedBox()),
  );
}

void main() {
  testWidgets('renderiza título y acciones', (tester) async {
    await tester.pumpWidget(
      _host(
        TmAppBar(
          title: 'Inicio',
          actions: [TmIconButton(icon: Icons.search, tooltip: 'Buscar', onPressed: () {})],
        ),
      ),
    );

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
  });

  testWidgets('variante surface usa surface y borde inferior', (tester) async {
    await tester.pumpWidget(_host(const TmAppBar(title: 'Inicio')));

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.backgroundColor, TmColorScheme.light().surface);
    expect(appBar.shape, isA<Border>());
  });

  testWidgets('variante primary usa el color primario', (tester) async {
    await tester.pumpWidget(_host(const TmAppBar(title: 'Inicio', variant: TmAppBarVariant.primary)));

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.backgroundColor, TmColorScheme.light().primary);
    expect(appBar.shape, isNull);
  });

  testWidgets('preferredSize incluye el bottom', (tester) async {
    const tabs = TmTabs(items: [TmNavigationItem(label: 'Uno')]);
    const appBar = TmAppBar(title: 'Inicio', bottom: tabs);

    expect(appBar.preferredSize.height, kToolbarHeight + tabs.preferredSize.height);
  });
}
