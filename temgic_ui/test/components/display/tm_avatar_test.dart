import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra iniciales en mayúscula (máximo 2)', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(initials: 'john doe')));

    expect(find.text('JO'), findsOneWidget);
  });

  testWidgets('usa ícono por defecto cuando no hay imagen ni iniciales', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(icon: Icons.storefront_outlined)));

    expect(find.byIcon(Icons.storefront_outlined), findsOneWidget);
  });

  testWidgets('respeta el tamaño', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(initials: 'JD', size: TmAvatarSize.large)));

    final size = tester.getSize(find.byType(TmAvatar));
    expect(size.width, TmSizes.avatarLg);
    expect(size.height, TmSizes.avatarLg);
  });

  testWidgets('dimension sobreescribe el tamaño', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(initials: 'JD', dimension: 100)));

    final size = tester.getSize(find.byType(TmAvatar));
    expect(size.width, 100);
    expect(size.height, 100);
  });

  testWidgets('con assetName muestra una imagen', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(assetName: 'assets/images/logo.webp')));

    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('muestra el punto de estado', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(initials: 'JD', status: TmAvatarStatus.online)));

    final containers = find.descendant(of: find.byType(TmAvatar), matching: find.byType(Container));
    // avatar + dot
    expect(containers, findsNWidgets(2));
  });

  testWidgets('cae a iniciales si la imagen falla', (tester) async {
    await tester.pumpWidget(_wrap(const TmAvatar(imageUrl: 'https://example.com/avatar.png', initials: 'JD')));

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('JD'), findsOneWidget);
  });
}
