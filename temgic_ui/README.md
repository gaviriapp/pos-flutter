# Temgic UI

Design system y componentes de producto transversales para las apps de Temgic
(Flutter). Flutter provee las primitivas; Temgic UI provee las decisiones de
diseño y los componentes reutilizables.

## Features

- **Tema configurable**: colores, tipografía y sombras por app vía
  `TmTheme` (`ThemeExtension`), con light/dark incluidos.
- **Form-capable**: los componentes que entran en un formulario soportan modo
  plano y reactive (`reactive_forms`) con `formControl`/`formControlName`.
- **Widgetbook**: cada componente tiene use case con sus variantes en `example/`.
- **Tests**: cobertura por componente en `test/`.

## Getting started

Agrega el paquete a tu `pubspec.yaml`:

```yaml
dependencies:
  temgic_ui:
    path: ../temgic_ui # o la versión publicada
```

Define tu fuente en el `pubspec.yaml` de la app (sección `fonts:`) y pásala al tema.

## Usage

```dart
import 'package:temgic_ui/temgic_ui.dart';

MaterialApp(
  theme: TmTheme.light(fontFamily: 'Lexend'),
  darkTheme: TmTheme.dark(fontFamily: 'Lexend'),
  themeMode: ThemeMode.system,
  home: TmPage(
    appBar: TmAppBar(title: 'Inicio'),
    child: TmSection(
      title: 'Resumen',
      child: TmCard(
        child: TmButton(label: 'Guardar', onPressed: () {}),
      ),
    ),
  ),
)
```

- Páginas dentro de un shell de navegación (go_router): `TmPage.content`.
- Formularios: `TmInput(formControlName: 'email')`, `TmDatePicker(formControlName: 'fecha')`, etc.
- Colores de la app: `TmTheme.light(colors: TmColorScheme(...))`.

## Documentación

| Archivo | Contenido |
| --- | --- |
| [`.ai/components_catalog.md`](.ai/components_catalog.md) | Inventario de componentes: qué usar para construir pantallas. |
| [`.ai/new_component.md`](.ai/new_component.md) | Checklist para agregar un componente nuevo. |
| [`AGENTS.md`](AGENTS.md) | Guía de trabajo para agentes de IA. |

Ejemplos interactivos: `cd example && flutter run` (widgetbook).
