import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra estados y progreso', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmUploadProgress(
          files: [
            TmFileItem(name: 'subiendo.pdf', size: 100, status: TmUploadStatus.uploading, progress: 0.4),
            TmFileItem(name: 'listo.pdf', size: 100, status: TmUploadStatus.success, progress: 1),
            TmFileItem(name: 'error.pdf', size: 100, status: TmUploadStatus.error),
            TmFileItem(name: 'espera.pdf', size: 100),
          ],
        ),
      ),
    );

    expect(find.text('40%'), findsOneWidget);
    expect(find.text('En espera'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);

    final bar = tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator).first);
    expect(bar.value, 0.4);
  });

  testWidgets('cancelar y reintentar disparan sus callbacks', (tester) async {
    TmFileItem? cancelled;
    TmFileItem? retried;

    await tester.pumpWidget(
      _wrap(
        TmUploadProgress(
          files: const [
            TmFileItem(name: 'subiendo.pdf', size: 100, status: TmUploadStatus.uploading, progress: 0.4),
            TmFileItem(name: 'error.pdf', size: 100, status: TmUploadStatus.error),
          ],
          onCancel: (file) => cancelled = file,
          onRetry: (file) => retried = file,
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.close));
    expect(cancelled?.name, 'subiendo.pdf');

    await tester.tap(find.byIcon(Icons.refresh));
    expect(retried?.name, 'error.pdf');
  });
}
