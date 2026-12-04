import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import 'tm_input.dart';

/// Input de búsqueda de TEMGIC UI.
///
/// Es un wrapper sobre [TmInput] que añade:
/// - Ícono de búsqueda al inicio.
/// - Botón para limpiar el texto cuando hay contenido.
/// - `TextInputAction.search` por defecto.
///
/// Soporta modo plano, [formControlName] (dentro de un `ReactiveForm`) y
/// [formControl] (reactive suelto).
///
/// ## Ejemplo:
/// ```dart
/// TmSearchInput(
///   hintText: 'Buscar...',
///   onChanged: (value) => _performSearch(value),
///   onClear: () => _clearSearch(),
/// )
/// ```
class TmSearchInput extends StatefulWidget {
  /// Controlador del texto (modo plano).
  final TextEditingController? controller;

  /// Control de reactive_forms para uso suelto, sin `ReactiveForm`.
  final FormControl<String>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro.
  final String? formControlName;

  /// Callback cuando el texto cambia. Recibe el valor como [String].
  final ValueChanged<String>? onChanged;

  /// Callback cuando se completa la edición. Recibe el valor como [String].
  final ValueChanged<String>? onSubmitted;

  /// Callback cuando se presiona el botón de limpiar
  final VoidCallback? onClear;

  /// Texto del placeholder
  final String? hintText;

  /// Texto del label que aparece arriba del input
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda que aparece debajo del input
  final String? helperText;

  /// Texto de error que aparece debajo del input (solo modo plano)
  final String? errorText;

  /// Si el input está habilitado (solo modo plano)
  final bool enabled;

  /// Acción del teclado
  final TextInputAction? textInputAction;

  /// Validadores de formato de entrada
  final List<TextInputFormatter>? inputFormatters;

  /// Longitud máxima del texto
  final int? maxLength;

  /// Si se debe seleccionar todo el texto al obtener foco
  final bool autofocus;

  /// Si se debe mostrar el contador de caracteres
  final bool showCounter;

  /// Nodo de foco del input
  final FocusNode? focusNode;

  /// Mensajes de validación personalizados (solo modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el campo es inválido y tocado
  /// (solo modo reactive)
  final bool showErrors;

  const TmSearchInput({
    super.key,
    this.controller,
    this.formControl,
    this.formControlName,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.hintText,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.autofocus = false,
    this.showCounter = false,
    this.focusNode,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  State<TmSearchInput> createState() => _TmSearchInputState();
}

class _TmSearchInputState extends State<TmSearchInput> {
  TextEditingController? _effectiveController;
  bool _ownsController = false;
  bool _hasText = false;

  bool get _isReactive => widget.formControl != null || widget.formControlName != null;

  @override
  void initState() {
    super.initState();
    _attachPlainController();
  }

  @override
  void didUpdateWidget(TmSearchInput oldWidget) {
    super.didUpdateWidget(oldWidget);

    final wasReactive = oldWidget.formControl != null || oldWidget.formControlName != null;
    final controllerChanged = !_isReactive && widget.controller != oldWidget.controller;

    if (wasReactive != _isReactive || controllerChanged) {
      _detachPlainController();
      _attachPlainController();
    }
  }

  @override
  void dispose() {
    _detachPlainController();
    super.dispose();
  }

  void _attachPlainController() {
    if (_isReactive) {
      return;
    }

    if (widget.controller != null) {
      _effectiveController = widget.controller;
      _ownsController = false;
    } else {
      _effectiveController = TextEditingController();
      _ownsController = true;
    }
    _hasText = _effectiveController!.text.isNotEmpty;
    _effectiveController!.addListener(_onTextChanged);
  }

  void _detachPlainController() {
    _effectiveController?.removeListener(_onTextChanged);
    if (_ownsController) {
      _effectiveController?.dispose();
    }
    _effectiveController = null;
    _ownsController = false;
  }

  void _onTextChanged() {
    final hasText = _effectiveController?.text.isNotEmpty ?? false;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  void _clearPlainText() {
    _effectiveController?.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    if (_isReactive) {
      return ReactiveValueListenableBuilder<String>(
        formControl: widget.formControl,
        formControlName: widget.formControlName,
        builder: (context, control, child) {
          return _buildField(
            context,
            hasText: (control.value ?? '').isNotEmpty,
            onClear: () {
              control.updateValue('');
              widget.onChanged?.call('');
              widget.onClear?.call();
            },
          );
        },
      );
    }

    return _buildField(context, hasText: _hasText, onClear: _clearPlainText);
  }

  Widget _buildField(BuildContext context, {required bool hasText, required VoidCallback onClear}) {
    final tm = TmTheme.of(context);

    return TmInput<String>(
      controller: _effectiveController,
      formControl: widget.formControl,
      formControlName: widget.formControlName,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      hintText: widget.hintText,
      labelText: widget.labelText,
      labelStyle: widget.labelStyle,
      helperText: widget.helperText,
      errorText: widget.errorText,
      prefixIcon: Icon(Icons.search_outlined, color: tm.colors.textSecondary),
      suffixIcon: hasText
          ? IconButton(
              icon: Icon(Icons.close, color: tm.colors.textSecondary),
              onPressed: widget.enabled ? onClear : null,
            )
          : null,
      enabled: widget.enabled,
      keyboardType: TextInputType.text,
      textInputAction: widget.textInputAction ?? TextInputAction.search,
      inputFormatters: widget.inputFormatters,
      maxLength: widget.maxLength,
      showCounter: widget.showCounter,
      autofocus: widget.autofocus,
      focusNode: widget.focusNode,
      validationMessages: widget.validationMessages,
      showErrors: widget.showErrors,
    );
  }
}
