import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra máximo N avatares y el contador +N', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmAvatarGroup(
          max: 3,
          avatars: [
            TmAvatar(initials: 'JD'),
            TmAvatar(initials: 'MP'),
            TmAvatar(initials: 'AL'),
            TmAvatar(initials: 'RC'),
            TmAvatar(initials: 'SG'),
          ],
        ),
      ),
    );

    expect(find.text('+2'), findsOneWidget);
    expect(find.byType(TmAvatar), findsNWidgets(4));
  });

  testWidgets('sin excedentes no muestra contador', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmAvatarGroup(
          max: 3,
          avatars: [
            TmAvatar(initials: 'JD'),
            TmAvatar(initials: 'MP'),
          ],
        ),
      ),
    );

    expect(find.textContaining('+'), findsNothing);
    expect(find.byType(TmAvatar), findsNWidgets(2));
  });
}
