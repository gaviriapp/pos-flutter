import 'dart:async';

import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../inputs/tm_input_decoration.dart';

/// Autocomplete de TEMGIC UI (búsqueda con sugerencias).
///
/// Ideal para buscar productos en un POS: aplica [debounce], muestra un
/// spinner mientras busca y las sugerencias en un panel flotante debajo del
/// campo. Soporta `optionsBuilder` sync o async.
///
/// ## Ejemplo:
/// ```dart
/// TmAutocomplete<Product>(
///   hint: 'Buscar productos...',
///   optionsBuilder: (query) async => searchProducts(query),
///   displayStringForOption: (product) => product.name,
///   itemBuilder: (context, product, query) => TmListTile(
///     title: product.name,
///     subtitle: product.sku,
///   ),
///   onSelected: (product) {},
/// )
/// ```
class TmAutocomplete<T extends Object> extends StatefulWidget {
  /// Texto del placeholder
  final String? hint;

  /// Tiempo de espera antes de buscar
  final Duration debounce;

  /// Longitud mínima de la consulta para buscar
  final int minQueryLength;

  /// Genera las opciones para una consulta (sync o async)
  final FutureOr<Iterable<T>> Function(String query) optionsBuilder;

  /// Texto que representa una opción (se usa al seleccionar)
  final String Function(T option) displayStringForOption;

  /// Constructor de cada sugerencia
  final Widget Function(BuildContext context, T option, String query) itemBuilder;

  /// Callback al seleccionar una opción
  final ValueChanged<T>? onSelected;

  /// Callback en cada cambio de texto (sin debounce)
  final ValueChanged<String>? onQueryChanged;

  /// Callback al enviar
  final ValueChanged<String>? onSubmitted;

  /// Constructor del estado vacío (default: "Sin resultados")
  final Widget Function(BuildContext context, String query)? emptyBuilder;

  /// Si está habilitado
  final bool enabled;

  /// Si toma foco al montar
  final bool autofocus;

  /// Nodo de foco
  final FocusNode? focusNode;

  /// Controlador externo del texto
  final TextEditingController? controller;

  /// Alto máximo del panel de sugerencias
  final double maxHeight;

  const TmAutocomplete({
    super.key,
    required this.optionsBuilder,
    required this.displayStringForOption,
    required this.itemBuilder,
    this.hint,
    this.debounce = const Duration(milliseconds: 300),
    this.minQueryLength = 1,
    this.onSelected,
    this.onQueryChanged,
    this.onSubmitted,
    this.emptyBuilder,
    this.enabled = true,
    this.autofocus = false,
    this.focusNode,
    this.controller,
    this.maxHeight = 280,
  });

  @override
  State<TmAutocomplete<T>> createState() => _TmAutocompleteState<T>();
}

class _TmAutocompleteState<T extends Object> extends State<TmAutocomplete<T>> {
  Timer? _debounceTimer;
  double? _fieldWidth;
  int _requestId = 0;
  bool _loading = false;
  bool _hasSearched = false;
  String _query = '';
  Iterable<T> _options = const [];

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  Future<Iterable<T>> _buildOptions(TextEditingValue value) async {
    final query = value.text.trim();
    _query = query;
    _debounceTimer?.cancel();

    if (query.length < widget.minQueryLength) {
      _requestId++;
      _options = const [];
      _hasSearched = false;
      if (mounted) {
        setState(() => _loading = false);
      }
      return const [];
    }

    if (widget.debounce > Duration.zero) {
      await Future<void>.delayed(widget.debounce);
    }

    final id = ++_requestId;
    if (mounted) {
      setState(() => _loading = true);
    }

    try {
      final result = await widget.optionsBuilder(query);
      if (id != _requestId) {
        return _options;
      }
      _options = result;
      _hasSearched = true;
      if (mounted) {
        setState(() => _loading = false);
      }
      return result;
    } catch (_) {
      if (id != _requestId) {
        return _options;
      }
      _options = const [];
      _hasSearched = true;
      if (mounted) {
        setState(() => _loading = false);
      }
      return const [];
    }
  }

  bool get _showEmpty => !_loading && _hasSearched && _query.length >= widget.minQueryLength && _options.isEmpty;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        RawAutocomplete<T>(
          textEditingController: widget.controller,
          focusNode: widget.focusNode,
          optionsBuilder: _buildOptions,
          displayStringForOption: widget.displayStringForOption,
          onSelected: widget.onSelected,
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                if (width.isFinite && width != _fieldWidth) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) {
                      setState(() => _fieldWidth = width);
                    }
                  });
                }

                return ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, child) {
                    final hasText = value.text.isNotEmpty;

                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      enabled: widget.enabled,
                      autofocus: widget.autofocus,
                      textInputAction: TextInputAction.search,
                      onChanged: widget.onQueryChanged,
                      onSubmitted: (text) {
                        onFieldSubmitted();
                        widget.onSubmitted?.call(text);
                      },
                      style: TmInputDecoration.textStyle(context),
                      decoration: TmInputDecoration.build(
                        context,
                        hintText: widget.hint,
                        enabled: widget.enabled,
                        prefixIcon: Icon(
                          Icons.search_outlined,
                          color: widget.enabled ? colors.textSecondary : colors.textDisabled,
                        ),
                        suffixIcon: _loading
                            ? Padding(
                                padding: const EdgeInsets.all(TmSpacing.sm),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: colors.primary),
                                ),
                              )
                            : hasText
                            ? IconButton(
                                icon: Icon(Icons.close, color: colors.textSecondary),
                                tooltip: 'Limpiar',
                                onPressed: () {
                                  controller.clear();
                                  widget.onQueryChanged?.call('');
                                },
                              )
                            : null,
                      ),
                    );
                  },
                );
              },
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            final list = options.toList();
            final width = _fieldWidth ?? 320;

            return Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: width,
                    constraints: BoxConstraints(maxHeight: widget.maxHeight),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(TmRadius.md),
                      border: Border.all(color: colors.border),
                      boxShadow: tm.shadows.md,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: TmSpacing.xs),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final option = list[index];

                        return InkWell(
                          onTap: () => onSelected(option),
                          child: widget.itemBuilder(context, option, _query),
                        );
                      },
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (_showEmpty)
          Padding(
            padding: const EdgeInsets.only(top: TmSpacing.xs),
            child:
                widget.emptyBuilder?.call(context, _query) ??
                Text('Sin resultados', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          ),
      ],
    );
  }
}
