import 'dart:async';

import 'package:flutter/material.dart';

import '../inputs/tm_search_input.dart';

/// Barra de búsqueda de TEMGIC UI con debounce.
///
/// No muestra sugerencias: emite la consulta ya debounced para que la app
/// pinte los resultados donde quiera. Para sugerencias usa `TmAutocomplete`.
///
/// ## Ejemplo:
/// ```dart
/// TmSearchBar(
///   hint: 'Buscar productos...',
///   debounce: const Duration(milliseconds: 300),
///   onQueryChanged: (query) => _search(query),
/// )
/// ```
class TmSearchBar extends StatefulWidget {
  /// Texto del placeholder
  final String? hint;

  /// Tiempo de espera antes de emitir la consulta
  final Duration debounce;

  /// Callback con la consulta (ya debounced)
  final ValueChanged<String>? onQueryChanged;

  /// Callback al enviar
  final ValueChanged<String>? onSubmitted;

  /// Callback al limpiar
  final VoidCallback? onClear;

  /// Si está habilitado
  final bool enabled;

  /// Si toma foco al montar
  final bool autofocus;

  /// Consulta inicial
  final String initialQuery;

  /// Nodo de foco
  final FocusNode? focusNode;

  const TmSearchBar({
    super.key,
    this.hint,
    this.debounce = const Duration(milliseconds: 300),
    this.onQueryChanged,
    this.onSubmitted,
    this.onClear,
    this.enabled = true,
    this.autofocus = false,
    this.initialQuery = '',
    this.focusNode,
  });

  @override
  State<TmSearchBar> createState() => _TmSearchBarState();
}

class _TmSearchBarState extends State<TmSearchBar> {
  late final TextEditingController _controller = TextEditingController(text: widget.initialQuery);
  Timer? _debounce;
  String _lastEmitted = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _handleChanged(String value) {
    _debounce?.cancel();

    if (widget.debounce <= Duration.zero) {
      _emit(value);
      return;
    }

    _debounce = Timer(widget.debounce, () => _emit(value));
  }

  void _emit(String query) {
    if (query == _lastEmitted) {
      return;
    }
    _lastEmitted = query;
    widget.onQueryChanged?.call(query);
  }

  void _handleClear() {
    _debounce?.cancel();
    _emit('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return TmSearchInput(
      controller: _controller,
      focusNode: widget.focusNode,
      hintText: widget.hint,
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      onChanged: _handleChanged,
      onSubmitted: widget.onSubmitted,
      onClear: _handleClear,
    );
  }
}
