import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

void main() {
  test('formatTmFileSize formatea bytes, KB y MB', () {
    expect(formatTmFileSize(800), '800 B');
    expect(formatTmFileSize(2048), '2.0 KB');
    expect(formatTmFileSize(5 * 1024 * 1024), '5.0 MB');
  });

  test('extension e isImage', () {
    const image = TmFileItem(name: 'foto.PNG', size: 1);
    expect(image.extension, 'png');
    expect(image.isImage, isTrue);

    const doc = TmFileItem(name: 'factura.pdf', size: 1);
    expect(doc.extension, 'pdf');
    expect(doc.isImage, isFalse);

    const noExtension = TmFileItem(name: 'archivo', size: 1);
    expect(noExtension.extension, isNull);
  });

  test('copyWith reemplaza estado y progreso', () {
    const file = TmFileItem(name: 'factura.pdf', size: 100);
    final updated = file.copyWith(status: TmUploadStatus.success, progress: 1);

    expect(updated.name, 'factura.pdf');
    expect(updated.status, TmUploadStatus.success);
    expect(updated.progress, 1);
    expect(file.status, TmUploadStatus.pending);
  });
}
