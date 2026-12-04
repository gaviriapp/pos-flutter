import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _host(Widget child) {
  return MaterialApp(
    theme: TmTheme.light(),
    home: Scaffold(body: Center(child: child)),
  );
}

bool _isCircleWithColor(Widget widget, Color color) {
  if (widget is! Container) {
    return false;
  }
  final decoration = widget.decoration;
  return decoration is BoxDecoration && decoration.shape == BoxShape.circle && decoration.color == color;
}

Material _pillMaterial(WidgetTester tester) {
  return tester.widget<Material>(find.ancestor(of: find.text('Maximiliano'), matching: find.byType(Material)).first);
}

void main() {
  testWidgets('renderiza nombre, punto de estado y avatar por defecto', (tester) async {
    await tester.pumpWidget(_host(const TmUserStatusBar(userName: 'Maximiliano')));

    expect(find.text('Maximiliano'), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(
      find.byWidgetPredicate((widget) => _isCircleWithColor(widget, TmColorScheme.light().success)),
      findsOneWidget,
    );
    expect(_pillMaterial(tester).color, TmColorScheme.light().primary);
  });

  testWidgets('multiAction muestra avatar y configuración', (tester) async {
    await tester.pumpWidget(
      _host(const TmUserStatusBar(userName: 'Maximiliano', variant: TmUserStatusBarVariant.multiAction)),
    );

    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
  });

  testWidgets('clean muestra el icono de usuario simple', (tester) async {
    await tester.pumpWidget(
      _host(const TmUserStatusBar(userName: 'Maximiliano', variant: TmUserStatusBarVariant.clean)),
    );

    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    expect(find.byIcon(Icons.settings_outlined), findsNothing);
  });

  testWidgets('actions reemplaza las acciones por defecto', (tester) async {
    await tester.pumpWidget(
      _host(
        const TmUserStatusBar(
          userName: 'Maximiliano',
          variant: TmUserStatusBarVariant.multiAction,
          actions: [Icon(Icons.notifications_outlined)],
        ),
      ),
    );

    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
    expect(find.byIcon(Icons.person), findsNothing);
    expect(find.byIcon(Icons.settings_outlined), findsNothing);
  });

  testWidgets('solo las acciones disparan callbacks', (tester) async {
    var profileTaps = 0;
    var settingsTaps = 0;

    await tester.pumpWidget(
      _host(
        TmUserStatusBar(
          userName: 'Maximiliano',
          variant: TmUserStatusBarVariant.multiAction,
          onProfileTap: () => profileTaps++,
          onSettingsTap: () => settingsTaps++,
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.person));
    expect(profileTaps, 1);
    expect(settingsTaps, 0);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    expect(profileTaps, 1);
    expect(settingsTaps, 1);

    await tester.tap(find.text('Maximiliano'));
    expect(profileTaps, 1);
    expect(settingsTaps, 1);
  });

  testWidgets('aplica colores personalizados de fondo, contenido y estado', (tester) async {
    const background = Color(0xFFFFFFFF);
    const foreground = Color(0xFF1A1A1A);
    const statusColor = Color(0xFF00FF00);

    await tester.pumpWidget(
      _host(
        const TmUserStatusBar(
          userName: 'Maximiliano',
          backgroundColor: background,
          foregroundColor: foreground,
          statusColor: statusColor,
        ),
      ),
    );

    final material = _pillMaterial(tester);
    expect(material.color, background);
    expect(material.shape, isA<StadiumBorder>());
    expect(tester.widget<Text>(find.text('Maximiliano')).style?.color, foreground);
    expect(tester.widget<Icon>(find.byIcon(Icons.person)).color, foreground);
    expect(find.byWidgetPredicate((widget) => _isCircleWithColor(widget, statusColor)), findsOneWidget);
  });
}
