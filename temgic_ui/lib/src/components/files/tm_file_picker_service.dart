import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import 'models/tm_file_item.dart';
import 'models/tm_image_source.dart';

/// Servicio de picking de la sección Files.
///
/// Centraliza la lógica con `file_picker` (archivos) e `image_picker`
/// (imágenes). Puede usarse directamente desde la app cuando se necesita
/// seleccionar un archivo sin renderizar un componente de carga. Los overrides
/// `debug*` existen solo para tests.
class TmFilePickerService {
  TmFilePickerService._();

  static const _imageExtensions = ['png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp', 'heic'];

  /// Override de picking de archivos (solo tests).
  @visibleForTesting
  static Future<List<TmFileItem>> Function(List<String>? allowedExtensions)? debugPickFilesOverride;

  /// Override de picking de imágenes (solo tests).
  @visibleForTesting
  static Future<List<TmFileItem>> Function(TmImageSource source, bool multiple)? debugPickImagesOverride;

  /// Abre el file picker y devuelve los archivos seleccionados.
  static Future<List<TmFileItem>> pickFiles({List<String>? allowedExtensions}) async {
    if (debugPickFilesOverride != null) {
      return debugPickFilesOverride!(allowedExtensions);
    }

    final hasExtensions = allowedExtensions != null && allowedExtensions.isNotEmpty;

    final files = await FilePicker.pickFiles(
      type: hasExtensions ? FileType.custom : FileType.any,
      allowedExtensions: hasExtensions ? allowedExtensions : null,
    );

    return Future.wait(files.map(_fromPlatformFile));
  }

  static Future<TmFileItem> _fromPlatformFile(PlatformFile file) async {
    final extension = file.extension?.toLowerCase();
    final isImage = extension != null && _imageExtensions.contains(extension);

    final bytes = isImage ? await file.readAsBytes() : null;
    final size = file.lengthSync() ?? await file.length() ?? 0;

    return TmFileItem(name: file.name, size: size, bytes: bytes, data: file.xFile);
  }

  /// Abre el image picker y devuelve las imágenes seleccionadas.
  static Future<List<TmFileItem>> pickImages({required TmImageSource source, bool multiple = true}) async {
    if (debugPickImagesOverride != null) {
      return debugPickImagesOverride!(source, multiple);
    }

    final picker = ImagePicker();
    final imageSource = source == TmImageSource.camera ? ImageSource.camera : ImageSource.gallery;

    if (multiple && source == TmImageSource.gallery) {
      final files = await picker.pickMultiImage();
      return Future.wait(files.map(_fromXFile));
    }

    final file = await picker.pickImage(source: imageSource);
    if (file == null) {
      return const [];
    }
    return [await _fromXFile(file)];
  }

  static Future<TmFileItem> _fromXFile(XFile file) async {
    final bytes = await file.readAsBytes();

    return TmFileItem(name: file.name, size: bytes.length, bytes: bytes, mimeType: file.mimeType, data: file);
  }
}
