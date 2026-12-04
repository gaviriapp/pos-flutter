import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

const _navItems = [
  TmNavigationItem(label: 'Inicio', icon: Icons.home_outlined),
  TmNavigationItem(
    label: 'Pedidos',
    icon: Icons.receipt_long_outlined,
    badge: '3',
  ),
  TmNavigationItem(label: 'Productos', icon: Icons.inventory_2_outlined),
  TmNavigationItem(label: 'Ajustes', icon: Icons.settings_outlined),
];

final navigationDirectory = WidgetbookComponent(
  name: 'Navigation',
  useCases: [
    WidgetbookUseCase(
      name: 'App Bar',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmAppBarVariant.values,
          initialOption: TmAppBarVariant.surface,
          labelBuilder: (value) =>
              value == TmAppBarVariant.surface ? 'Surface' : 'Primary',
        );
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Inicio',
        );
        final centerTitle = context.knobs.boolean(
          label: 'Center Title',
          initialValue: false,
        );
        final showActions = context.knobs.boolean(
          label: 'Actions',
          initialValue: true,
        );
        final showTabs = context.knobs.boolean(
          label: 'Tabs (bottom)',
          initialValue: false,
        );

        return Scaffold(
          appBar: TmAppBar(
            title: title.isEmpty ? 'Título' : title,
            variant: variant,
            centerTitle: centerTitle,
            actions: showActions
                ? [
                    TmIconButton(
                      icon: Icons.search,
                      tooltip: 'Buscar',
                      onPressed: () {},
                    ),
                    TmIconButton(
                      icon: Icons.notifications_outlined,
                      tooltip: 'Notificaciones',
                      onPressed: () {},
                    ),
                  ]
                : null,
            bottom: showTabs
                ? TmTabs(
                    items: const [
                      TmNavigationItem(label: 'Resumen'),
                      TmNavigationItem(label: 'Historial'),
                    ],
                    onChanged: (_) {},
                  )
                : null,
          ),
          body: const _DemoBody(),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Tabs',
      builder: (context) {
        final scrollable = context.knobs.boolean(
          label: 'Scrollable',
          initialValue: false,
        );
        final withIcons = context.knobs.boolean(
          label: 'Icons',
          initialValue: false,
        );

        return _TabsDemo(scrollable: scrollable, withIcons: withIcons);
      },
    ),
    WidgetbookUseCase(
      name: 'Sidebar',
      builder: (context) {
        final showHeader = context.knobs.boolean(
          label: 'Header',
          initialValue: true,
        );
        final showFooter = context.knobs.boolean(
          label: 'Footer',
          initialValue: true,
        );

        return _SidebarDemo(showHeader: showHeader, showFooter: showFooter);
      },
    ),
    WidgetbookUseCase(
      name: 'Sidebar Accordion',
      builder: (context) {
        final showIcons = context.knobs.boolean(
          label: 'Icons',
          initialValue: true,
        );

        return _SidebarAccordionDemo(showIcons: showIcons);
      },
    ),
    WidgetbookUseCase(
      name: 'Bottom Bar',
      builder: (context) {
        final showBadge = context.knobs.boolean(
          label: 'Badge',
          initialValue: true,
        );
        final disabled = context.knobs.boolean(
          label: 'Disabled item',
          initialValue: false,
        );

        return _BottomBarDemo(showBadge: showBadge, disabled: disabled);
      },
    ),
    WidgetbookUseCase(
      name: 'Pagination',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmPaginationVariant.values,
          initialOption: TmPaginationVariant.full,
          labelBuilder: (value) =>
              value == TmPaginationVariant.full ? 'Full' : 'Compact',
        );
        final totalPages = context.knobs.int.slider(
          label: 'Total Pages',
          initialValue: 10,
          min: 2,
          max: 20,
        );

        return _PaginationDemo(variant: variant, totalPages: totalPages);
      },
    ),
    WidgetbookUseCase(
      name: 'User Status Bar',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmUserStatusBarVariant.values,
          initialOption: TmUserStatusBarVariant.multiAction,
          labelBuilder: (value) => switch (value) {
            TmUserStatusBarVariant.singleAction => 'Single action',
            TmUserStatusBarVariant.multiAction => 'Multi action',
            TmUserStatusBarVariant.clean => 'Clean',
          },
        );
        final userName = context.knobs.string(
          label: 'User name',
          initialValue: 'Maximiliano',
        );
        final lightPill = context.knobs.boolean(
          label: 'Light pill',
          initialValue: true,
        );

        return _UserStatusBarDemo(
          userName: userName,
          variant: variant,
          lightPill: lightPill,
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Shell (Web)',
      builder: (context) => const _ShellDemo(),
    ),
  ],
);

class _DemoBody extends StatelessWidget {
  const _DemoBody();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        'Contenido de la pantalla',
        style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
      ),
    );
  }
}

class _TabsDemo extends StatefulWidget {
  const _TabsDemo({required this.scrollable, required this.withIcons});

  final bool scrollable;
  final bool withIcons;

  @override
  State<_TabsDemo> createState() => _TabsDemoState();
}

class _TabsDemoState extends State<_TabsDemo> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final items = widget.withIcons
        ? const [
            TmNavigationItem(label: 'Resumen', icon: Icons.dashboard_outlined),
            TmNavigationItem(label: 'Historial', icon: Icons.history_outlined),
            TmNavigationItem(label: 'Ajustes', icon: Icons.settings_outlined),
            TmNavigationItem(label: 'Deshabilitado', enabled: false),
          ]
        : const [
            TmNavigationItem(label: 'Resumen'),
            TmNavigationItem(label: 'Historial'),
            TmNavigationItem(label: 'Ajustes'),
            TmNavigationItem(label: 'Deshabilitado', enabled: false),
          ];

    return Scaffold(
      appBar: TmAppBar(
        title: 'Tabs',
        bottom: TmTabs(
          items: items,
          selectedIndex: _selectedIndex,
          scrollable: widget.scrollable,
          onChanged: (index) => setState(() => _selectedIndex = index),
        ),
      ),
      body: Center(child: Text('Tab seleccionado: $_selectedIndex')),
    );
  }
}

class _SidebarDemo extends StatefulWidget {
  const _SidebarDemo({required this.showHeader, required this.showFooter});

  final bool showHeader;
  final bool showFooter;

  @override
  State<_SidebarDemo> createState() => _SidebarDemoState();
}

class _SidebarDemoState extends State<_SidebarDemo> {
  int _selectedIndex = 0;
  bool _collapsed = false;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.background,
      appBar: TmAppBar(
        title: 'Sidebar',
        leading: TmIconButton(
          icon: _collapsed ? Icons.menu : Icons.menu_open,
          tooltip: _collapsed ? 'Abrir menú' : 'Cerrar menú',
          onPressed: () => setState(() => _collapsed = !_collapsed),
        ),
      ),
      body: Row(
        children: [
          TmSidebar(
            items: _navItems,
            selectedIndex: _selectedIndex,
            collapsed: _collapsed,
            onSelect: (index) => setState(() => _selectedIndex = index),
            header: widget.showHeader
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.storefront, color: tm.colors.primary),
                      if (!_collapsed) ...[
                        const SizedBox(width: 8),
                        Text(
                          'Temgic POS',
                          style: tm.textTheme.bodySemiBold.copyWith(
                            color: tm.colors.textPrimary,
                          ),
                        ),
                      ],
                    ],
                  )
                : null,
            footer: widget.showFooter
                ? TmAvatar(initials: 'JD', size: TmAvatarSize.small)
                : null,
          ),
          Expanded(
            child: Center(child: Text('Ítem seleccionado: $_selectedIndex')),
          ),
        ],
      ),
    );
  }
}

class _SidebarAccordionDemo extends StatefulWidget {
  const _SidebarAccordionDemo({required this.showIcons});

  final bool showIcons;

  @override
  State<_SidebarAccordionDemo> createState() => _SidebarAccordionDemoState();
}

class _SidebarAccordionDemoState extends State<_SidebarAccordionDemo> {
  final Set<String> _openSections = {'catalog'};
  String _activeItemId = 'products';

  void _toggleSection(String id) {
    setState(() {
      if (!_openSections.add(id)) {
        _openSections.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.background,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TmSidebarAccordion(
            activeItemId: _activeItemId,
            sections: [
              TmSidebarSection(
                id: 'catalog',
                title: 'Catálogo',
                icon: widget.showIcons ? Icons.inventory_2_outlined : null,
                isOpen: _openSections.contains('catalog'),
                items: const [
                  TmSidebarItem(id: 'categories', label: 'Categorías'),
                  TmSidebarItem(id: 'products', label: 'Productos'),
                  TmSidebarItem(id: 'combos', label: 'Combos'),
                ],
              ),
              TmSidebarSection(
                id: 'reports',
                title: 'Reportes',
                icon: widget.showIcons ? Icons.bar_chart_outlined : null,
                isOpen: _openSections.contains('reports'),
                items: const [
                  TmSidebarItem(id: 'sales', label: 'Ventas'),
                  TmSidebarItem(id: 'closures', label: 'Cierres de caja'),
                ],
              ),
            ],
            onToggleSection: _toggleSection,
            onSelectItem: (id) => setState(() => _activeItemId = id),
            backgroundColor: tm.colors.background,
          ),
          Expanded(
            child: Center(
              child: Text(
                'Ítem activo: $_activeItemId',
                style: tm.textTheme.bodySM.copyWith(
                  color: tm.colors.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBarDemo extends StatefulWidget {
  const _BottomBarDemo({required this.showBadge, required this.disabled});

  final bool showBadge;
  final bool disabled;

  @override
  State<_BottomBarDemo> createState() => _BottomBarDemoState();
}

class _BottomBarDemoState extends State<_BottomBarDemo> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppBar(title: 'Bottom Bar'),
      body: Center(child: Text('Ítem seleccionado: $_selectedIndex')),
      bottomNavigationBar: TmBottomBar(
        selectedIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          const TmNavigationItem(label: 'Inicio', icon: Icons.home_outlined),
          TmNavigationItem(
            label: 'Pedidos',
            icon: Icons.receipt_long_outlined,
            badge: widget.showBadge ? '3' : null,
          ),
          TmNavigationItem(
            label: 'Ajustes',
            icon: Icons.settings_outlined,
            enabled: !widget.disabled,
          ),
        ],
      ),
    );
  }
}

class _PaginationDemo extends StatefulWidget {
  const _PaginationDemo({required this.variant, required this.totalPages});

  final TmPaginationVariant variant;
  final int totalPages;

  @override
  State<_PaginationDemo> createState() => _PaginationDemoState();
}

class _PaginationDemoState extends State<_PaginationDemo> {
  int _page = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppBar(title: 'Pagination'),
      body: Center(
        child: TmPagination(
          page: _page,
          totalPages: widget.totalPages,
          variant: widget.variant,
          onPageChanged: (page) => setState(() => _page = page),
        ),
      ),
    );
  }
}

class _ShellDemo extends StatefulWidget {
  const _ShellDemo();

  @override
  State<_ShellDemo> createState() => _ShellDemoState();
}

class _ShellDemoState extends State<_ShellDemo> {
  int _selectedIndex = 0;
  bool _collapsed = false;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      appBar: TmAppBar(
        title: 'Temgic POS',
        leading: TmIconButton(
          icon: _collapsed ? Icons.menu : Icons.menu_open,
          tooltip: _collapsed ? 'Abrir menú' : 'Cerrar menú',
          onPressed: () => setState(() => _collapsed = !_collapsed),
        ),
        actions: [
          TmIconButton(icon: Icons.search, tooltip: 'Buscar', onPressed: () {}),
          TmIconButton(
            icon: Icons.notifications_outlined,
            tooltip: 'Notificaciones',
            onPressed: () {},
          ),
        ],
      ),
      body: Row(
        children: [
          TmSidebar(
            items: _navItems,
            selectedIndex: _selectedIndex,
            collapsed: _collapsed,
            onSelect: (index) => setState(() => _selectedIndex = index),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: TmCard(
                child: Text(
                  'Shell web: TmAppBar + TmSidebar + contenido.\n\n'
                  'En tu app, el sidebar y el app bar viven en el builder del '
                  'ShellRoute de go_router y las páginas usan TmPage.content.',
                  style: tm.textTheme.bodySM.copyWith(
                    color: tm.colors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserStatusBarDemo extends StatelessWidget {
  const _UserStatusBarDemo({
    required this.userName,
    required this.variant,
    required this.lightPill,
  });

  final String userName;
  final TmUserStatusBarVariant variant;
  final bool lightPill;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.primary,
      body: Center(
        child: TmUserStatusBar(
          userName: userName.isEmpty ? 'Maximiliano' : userName,
          variant: variant,
          backgroundColor: lightPill ? tm.colors.background : null,
          foregroundColor: lightPill ? tm.colors.textPrimary : null,
          onProfileTap: () {},
          onSettingsTap: () {},
        ),
      ),
    );
  }
}
