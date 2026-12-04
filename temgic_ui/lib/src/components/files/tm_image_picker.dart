import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import '../overlay/tm_bottom_sheet.dart';
import 'models/tm_file_item.dart';
import 'models/tm_image_source.dart';
import 'tm_file_picker_service.dart';

/// Selector de imágenes de TEMGIC UI.
///
/// El design system hace el picking con `image_picker` y muestra un sheet
/// para elegir Cámara o Galería (Cámara se omite en web). Valida [maxFiles]
/// y [maxSize]. Soporta modo plano ([value]/[onChanged]) y reactive
/// ([formControl] o [formControlName] con `FormControl<List<TmFileItem>>`).
///
/// **iOS:** la app debe agregar `NSCameraUsageDescription` y
/// `NSPhotoLibraryUsageDescription` en su `Info.plist`.
///
/// ## Ejemplo:
/// ```dart
/// TmImagePicker(
///   labelText: 'Fotos',
///   multiple: true,
///   maxFiles: 3,
///   value: const [],
///   onChanged: (files) {},
/// )
/// ```
class TmImagePicker extends StatefulWidget {
  /// Label que aparece arriba
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si está habilitado (modo plano)
  final bool enabled;

  /// Imágenes actuales (modo plano)
  final List<TmFileItem> value;

  /// Callback de cambio (modo plano)
  final ValueChanged<List<TmFileItem>>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<List<TmFileItem>>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  /// Si permite seleccionar varias imágenes
  final bool multiple;

  /// Máximo de imágenes permitidas
  final int maxFiles;

  /// Tamaño máximo por imagen en bytes
  final int? maxSize;

  /// Orígenes permitidos
  final List<TmImageSource> sources;

  const TmImagePicker({
    super.key,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.value = const [],
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.validationMessages,
    this.showErrors = true,
    this.multiple = true,
    this.maxFiles = 3,
    this.maxSize,
    this.sources = const [TmImageSource.camera, TmImageSource.gallery],
  });

  @override
  State<TmImagePicker> createState() => _TmImagePickerState();
}

class _TmImagePickerState extends State<TmImagePicker> {
  String? _validationError;
  bool _picking = false;

  List<TmImageSource> get _availableSources {
    return widget.sources.where((source) => !(kIsWeb && source == TmImageSource.camera)).toList();
  }

  Future<void> _pick(TmFieldState<List<TmFileItem>> state) async {
    if (_picking) {
      return;
    }

    final sources = _availableSources;
    if (sources.isEmpty) {
      return;
    }

    TmImageSource? source;
    if (sources.length == 1) {
      source = sources.first;
    } else {
      source = await TmBottomSheet.actions<TmImageSource>(
        context,
        title: widget.labelText ?? 'Agregar imagen',
        actions: [
          for (final item in sources)
            TmSheetAction(
              value: item,
              label: item == TmImageSource.camera ? 'Cámara' : 'Galería',
              icon: item == TmImageSource.camera ? Icons.photo_camera_outlined : Icons.photo_library_outlined,
            ),
        ],
      );
    }

    if (source == null || !mounted) {
      return;
    }

    setState(() => _picking = true);

    try {
      final picked = await TmFilePickerService.pickImages(source: source, multiple: widget.multiple);

      if (!mounted || picked.isEmpty) {
        return;
      }

      final current = state.value ?? const <TmFileItem>[];
      final accepted = <TmFileItem>[];
      String? error;

      for (final file in picked) {
        if (current.length + accepted.length >= widget.maxFiles) {
          error = 'Máximo ${widget.maxFiles} imágenes';
          break;
        }
        if (widget.maxSize != null && file.size > widget.maxSize!) {
          error = '${file.name} supera ${formatTmFileSize(widget.maxSize!)}';
          continue;
        }
        accepted.add(file);
      }

      if (accepted.isNotEmpty) {
        state.onChanged?.call([...current, ...accepted]);
      }
      setState(() => _validationError = error);
    } finally {
      if (mounted) {
        setState(() => _picking = false);
      }
    }
  }

  void _remove(TmFieldState<List<TmFileItem>> state, int index) {
    final current = [...(state.value ?? const <TmFileItem>[])];
    if (index < 0 || index >= current.length) {
      return;
    }
    current.removeAt(index);
    state.onChanged?.call(current);
    setState(() => _validationError = null);
  }

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<List<TmFileItem>>(
      value: widget.value,
      onChanged: widget.onChanged == null
          ? null
          : (files) {
              if (files != null) {
                widget.onChanged!(files);
              }
            },
      formControl: widget.formControl,
      formControlName: widget.formControlName,
      validationMessages: widget.validationMessages,
      showErrors: widget.showErrors,
      enabled: widget.enabled,
      builder: (context, state) {
        final files = state.value ?? const <TmFileItem>[];

        return TmFieldLayout(
          labelText: widget.labelText,
          labelStyle: widget.labelStyle,
          helperText: widget.helperText,
          errorText: state.errorText ?? widget.errorText ?? _validationError,
          child: Wrap(
            spacing: TmSpacing.xs,
            runSpacing: TmSpacing.xs,
            children: [
              for (var i = 0; i < files.length; i++) _buildThumbnail(context, state, files[i], i),
              if (files.length < widget.maxFiles) _buildAddTile(context, state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildThumbnail(BuildContext context, TmFieldState<List<TmFileItem>> state, TmFileItem file, int index) {
    final colors = TmTheme.of(context).colors;

    return SizedBox(
      width: 96,
      height: 96,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(TmRadius.sm),
              child: file.bytes != null
                  ? Image.memory(
                      file.bytes!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _buildImageFallback(context),
                    )
                  : _buildImageFallback(context),
            ),
          ),
          if (state.onChanged != null)
            Positioned(
              top: 4,
              right: 4,
              child: Material(
                color: colors.surface,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: () => _remove(state, index),
                  customBorder: const CircleBorder(),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.close, size: 16, color: colors.iconSecondary),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildImageFallback(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Container(
      color: colors.surfaceVariant,
      alignment: Alignment.center,
      child: Icon(Icons.image_outlined, color: colors.iconSecondary),
    );
  }

  Widget _buildAddTile(BuildContext context, TmFieldState<List<TmFileItem>> state) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final canPick = state.enabled && state.onChanged != null && !_picking;

    return Material(
      color: colors.surfaceVariant,
      borderRadius: BorderRadius.circular(TmRadius.sm),
      child: InkWell(
        onTap: canPick ? () => _pick(state) : null,
        borderRadius: BorderRadius.circular(TmRadius.sm),
        child: Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(TmRadius.sm),
            border: Border.all(color: colors.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_picking)
                SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: colors.primary))
              else
                Icon(Icons.add_a_photo_outlined, size: 24, color: colors.iconSecondary),
              const SizedBox(height: TmSpacing.xxs),
              Text('Agregar', style: tm.textTheme.label.copyWith(color: colors.primary)),
            ],
          ),
        ),
      ),
    );
  }
}
