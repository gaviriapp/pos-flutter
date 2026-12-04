import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../display/tm_list_tile.dart';
import 'models/tm_file_item.dart';

/// Fila de preview de un archivo de TEMGIC UI.
///
/// Muestra thumbnail (si es imagen con bytes) o un ícono según el tipo,
/// el nombre, el tamaño y una acción para quitar.
///
/// ## Ejemplo:
/// ```dart
/// TmFilePreview(
///   file: TmFileItem(name: 'factura.pdf', size: 240000),
///   onRemove: () {},
/// )
/// ```
class TmFilePreview extends StatelessWidget {
  /// Archivo a mostrar
  final TmFileItem file;

  /// Callback para quitar el archivo
  final VoidCallback? onRemove;

  /// Callback al tocar la fila
  final VoidCallback? onTap;

  const TmFilePreview({super.key, required this.file, this.onRemove, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return TmListTile(
      leading: _buildThumbnail(context),
      title: file.name,
      subtitle: formatTmFileSize(file.size),
      trailing: onRemove == null
          ? null
          : IconButton(
              onPressed: onRemove,
              icon: Icon(Icons.close, size: 20, color: colors.iconSecondary),
              tooltip: 'Quitar',
              visualDensity: VisualDensity.compact,
            ),
      onTap: onTap,
      dense: true,
    );
  }

  Widget _buildThumbnail(BuildContext context) {
    if (file.isImage && file.bytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(TmRadius.sm),
        child: Image.memory(
          file.bytes!,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildIconBox(context),
        ),
      );
    }

    return _buildIconBox(context);
  }

  Widget _buildIconBox(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: colors.surfaceVariant, borderRadius: BorderRadius.circular(TmRadius.sm)),
      child: Icon(_iconFor(file), size: 20, color: colors.iconSecondary),
    );
  }

  IconData _iconFor(TmFileItem file) {
    if (file.isImage) {
      return Icons.image_outlined;
    }

    return switch (file.extension) {
      'pdf' => Icons.picture_as_pdf_outlined,
      'doc' || 'docx' => Icons.description_outlined,
      'xls' || 'xlsx' || 'csv' => Icons.table_chart_outlined,
      'zip' || 'rar' || '7z' => Icons.folder_zip_outlined,
      _ => Icons.insert_drive_file_outlined,
    };
  }
}
