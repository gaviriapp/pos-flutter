import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final searchFiltersDirectory = WidgetbookComponent(
  name: 'Search & Filters',
  useCases: [
    WidgetbookUseCase(
      name: 'Search Bar',
      builder: (context) {
        final debounceMs = context.knobs.int.slider(
          label: 'Debounce (ms)',
          initialValue: 300,
          min: 0,
          max: 800,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _SearchBarDemo(
          debounce: Duration(milliseconds: debounceMs),
          enabled: enabled,
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Autocomplete',
      builder: (context) {
        final debounceMs = context.knobs.int.slider(
          label: 'Debounce (ms)',
          initialValue: 250,
          min: 0,
          max: 800,
        );
        final minQueryLength = context.knobs.int.slider(
          label: 'Min Query Length',
          initialValue: 1,
          min: 0,
          max: 3,
        );

        return _AutocompleteDemo(
          debounce: Duration(milliseconds: debounceMs),
          minQueryLength: minQueryLength,
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Search Select',
      builder: (context) {
        final clearable = context.knobs.boolean(
          label: 'Clearable',
          initialValue: true,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _SearchSelectDemo(clearable: clearable, enabled: enabled);
      },
    ),
    WidgetbookUseCase(
      name: 'Filter Chip',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Disponibles',
        );
        final withIcon = context.knobs.boolean(
          label: 'Icon',
          initialValue: true,
        );
        final removable = context.knobs.boolean(
          label: 'Removable',
          initialValue: false,
        );

        return _FilterChipDemo(
          label: label.isEmpty ? 'Filtro' : label,
          withIcon: withIcon,
          removable: removable,
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Filter Bar',
      builder: (context) {
        final showFilters = context.knobs.boolean(
          label: 'Filters Button',
          initialValue: true,
        );

        return _FilterBarDemo(showFilters: showFilters);
      },
    ),
  ],
);

class _Preview extends StatelessWidget {
  const _Preview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          child: child,
        ),
      ),
    );
  }
}

class _SearchBarDemo extends StatefulWidget {
  const _SearchBarDemo({required this.debounce, required this.enabled});

  final Duration debounce;
  final bool enabled;

  @override
  State<_SearchBarDemo> createState() => _SearchBarDemoState();
}

class _SearchBarDemoState extends State<_SearchBarDemo> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TmSearchBar(
            hint: 'Buscar productos...',
            debounce: widget.debounce,
            enabled: widget.enabled,
            onQueryChanged: (query) => setState(() => _query = query),
          ),
          const SizedBox(height: 16),
          Text(
            _query.isEmpty
                ? 'Sin consulta (empieza a escribir)'
                : 'Consulta debounced: "$_query"',
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _Product {
  const _Product(this.name, this.sku);

  final String name;
  final String sku;
}

const _products = [
  _Product('Coca-Cola 400ml', 'COC-400'),
  _Product('Coca-Cola Zero 400ml', 'COC-Z400'),
  _Product('Agua Manantial 600ml', 'AGU-600'),
  _Product('Jugo Hit Mora 500ml', 'HIT-M500'),
  _Product('Papas Margarita 105g', 'MAR-105'),
  _Product('Chocolatina Jet', 'JET-001'),
  _Product('Galletas Festival', 'FES-001'),
  _Product('Pan tajado', 'PAN-001'),
  _Product('Leche Alqueria 1L', 'ALQ-1L'),
  _Product('Huevos AA x30', 'HUE-30'),
];

Future<List<_Product>> _searchProducts(String query) async {
  await Future<void>.delayed(const Duration(milliseconds: 250));
  final q = query.toLowerCase();
  return _products
      .where(
        (product) =>
            product.name.toLowerCase().contains(q) ||
            product.sku.toLowerCase().contains(q),
      )
      .toList();
}

class _AutocompleteDemo extends StatefulWidget {
  const _AutocompleteDemo({
    required this.debounce,
    required this.minQueryLength,
  });

  final Duration debounce;
  final int minQueryLength;

  @override
  State<_AutocompleteDemo> createState() => _AutocompleteDemoState();
}

class _AutocompleteDemoState extends State<_AutocompleteDemo> {
  _Product? _selected;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TmAutocomplete<_Product>(
            hint: 'Buscar productos...',
            debounce: widget.debounce,
            minQueryLength: widget.minQueryLength,
            optionsBuilder: _searchProducts,
            displayStringForOption: (product) => product.name,
            itemBuilder: (context, product, query) => TmListTile(
              leading: Icon(
                Icons.inventory_2_outlined,
                color: tm.colors.iconSecondary,
              ),
              title: product.name,
              subtitle: product.sku,
              dense: true,
            ),
            onSelected: (product) => setState(() => _selected = product),
          ),
          const SizedBox(height: 16),
          Text(
            _selected == null
                ? 'Sin producto seleccionado'
                : 'Seleccionado: ${_selected!.name}',
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _SearchSelectDemo extends StatefulWidget {
  const _SearchSelectDemo({required this.clearable, required this.enabled});

  final bool clearable;
  final bool enabled;

  @override
  State<_SearchSelectDemo> createState() => _SearchSelectDemoState();
}

class _SearchSelectDemoState extends State<_SearchSelectDemo> {
  int? _value = 1;

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: TmSearchSelect(
        labelText: 'Ciudad',
        hint: 'Selecciona una ciudad',
        helperText: 'Escribe para filtrar',
        clearable: widget.clearable,
        enabled: widget.enabled,
        items: const [
          TmSelectItem(id: 1, name: 'Medellín'),
          TmSelectItem(id: 2, name: 'Bogotá'),
          TmSelectItem(id: 3, name: 'Cali'),
          TmSelectItem(id: 4, name: 'Barranquilla'),
          TmSelectItem(id: 5, name: 'Medellín (Oriente)'),
          TmSelectItem(id: 6, name: 'Cartagena'),
        ],
        value: _value,
        onChanged: (value) => setState(() => _value = value),
      ),
    );
  }
}

class _FilterChipDemo extends StatefulWidget {
  const _FilterChipDemo({
    required this.label,
    required this.withIcon,
    required this.removable,
  });

  final String label;
  final bool withIcon;
  final bool removable;

  @override
  State<_FilterChipDemo> createState() => _FilterChipDemoState();
}

class _FilterChipDemoState extends State<_FilterChipDemo> {
  bool _selected = false;
  bool _removed = false;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    if (_removed) {
      return _Preview(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Chip eliminado',
              style: tm.textTheme.bodySM.copyWith(
                color: tm.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            TmButton(
              label: 'Restaurar',
              variant: TmButtonVariant.outlined,
              onPressed: () => setState(() => _removed = false),
            ),
          ],
        ),
      );
    }

    return _Preview(
      child: TmFilterChip(
        label: widget.label,
        selected: _selected,
        icon: widget.withIcon ? Icons.check_circle_outline : null,
        onSelected: (selected) => setState(() => _selected = selected),
        onDeleted: widget.removable
            ? () => setState(() => _removed = true)
            : null,
      ),
    );
  }
}

class _FilterBarDemo extends StatefulWidget {
  const _FilterBarDemo({required this.showFilters});

  final bool showFilters;

  @override
  State<_FilterBarDemo> createState() => _FilterBarDemoState();
}

class _FilterBarDemoState extends State<_FilterBarDemo> {
  final Set<String> _selected = {'Disponibles'};

  static const _labels = [
    'Disponibles',
    'Ofertas',
    'Sin stock',
    'Favoritos',
    'Nuevos',
  ];

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TmFilterBar(
            chips: [
              for (final label in _labels)
                TmFilterChip(
                  label: label,
                  selected: _selected.contains(label),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selected.add(label);
                      } else {
                        _selected.remove(label);
                      }
                    });
                  },
                ),
            ],
            onClearAll: () => setState(_selected.clear),
            onOpenFilters: widget.showFilters
                ? () {
                    TmBottomSheet.show(
                      context,
                      title: 'Filtros',
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Aquí irían los filtros avanzados '
                          '(precio, categoría, marca...).',
                          style: tm.textTheme.bodySM.copyWith(
                            color: tm.colors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  }
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            _selected.isEmpty
                ? 'Sin filtros activos'
                : 'Activos: ${_selected.join(', ')}',
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
        ],
      ),
    );
  }
}
