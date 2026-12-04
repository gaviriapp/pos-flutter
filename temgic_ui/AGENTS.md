# AGENTS

> Guía de trabajo para agentes de IA en el paquete **Temgic UI** (design system Flutter).

## Formato

* Después de crear o modificar archivos Dart, ejecuta `dart format <archivos>`.
* El ancho de línea (120) viene de `analysis_options.yaml` (`formatter.page_width`); no pases `--page-width`.
* Antes de cerrar una tarea: `flutter analyze` y `flutter test`.
* Si el cambio es solo documentación (`*.md`, `.ai/`), no hace falta analyze ni test.

## Documentación del DS

La carpeta `.ai/` contiene las reglas del paquete. Leer los archivos aplicables
**antes de crear o modificar componentes**:

| Archivo                     | Alcance                                                       |
| --------------------------- | ------------------------------------------------------------- |
| `.ai/components_catalog.md` | Inventario de componentes: qué usar para construir pantallas. |
| `.ai/new_component.md`      | Checklist para agregar un componente nuevo.                   |

Regla base: **reutilizar antes de crear**. Revisar el catálogo antes de añadir algo nuevo.

## Estructura

* `lib/src/foundations/` — tema y tokens (colors, typography, spacing, radius, sizes, shadows, theme).
* `lib/src/components/<seccion>/` — componentes por sección (buttons, inputs, selection, search_filters, display, feedback, layout, navigation, overlay, files).
* `lib/temgic_ui.dart` — exports públicos (todo lo que consume la app).
* `example/` — widgetbook con un use case por componente.
* `test/` — tests por sección (`test/components/<seccion>/`).

## Alcance del paquete

Temgic UI es un **design system**: solo foundations (tema/tokens) y componentes
visuales genéricos, reutilizables por cualquier app de Temgic sin conocer el
negocio.

**Sí pertenece al DS:**

* Foundations: colores, tipografía, espaciado, radios, tamaños, sombras, tema.
* Primitivos visuales sin dominio: botones, inputs, layout, feedback, overlay,
  navegación genérica, selección.
* Componentes reutilizables por cualquier app (que no representen un negocio).

**No pertenece al DS:**

* Pantallas y flujos con copy o semántica de negocio (pago, tickets/órdenes,
  menú/restaurante, turnos/caja...): esos viven en la app/feature.
* Modelos de negocio, orquestación de flujos o lógica de dominio.
* `FormGroup`, validadores de negocio, mappers y params de formularios: el DS
  solo expone binding (`formControl`/`formControlName`) y UI.

Checklist antes de crear un componente: ¿otra app de Temgic lo usaría sin
conocer el POS? ¿Tiene copy del negocio? ¿Representa un flujo? Si alguna
respuesta es sí → va en la app, no en el DS.

Componentes existentes que deben salir: ver `PENDING_REMOVAL.md` (raíz).

## Composición de widgets

Los componentes deben priorizar una estructura basada en **widgets pequeños y con responsabilidades claras**, evitando convertir un widget grande en una colección extensa de métodos `_buildX()`.

### Regla general

* Un método privado como `_buildBody()` o `_buildHeader()` **es válido** cuando representa una sección pequeña, específica de ese widget y no necesita existir como componente independiente.
* Si una sección es grande, tiene lógica propia, estado propio, configuración significativa o puede reutilizarse en otro lugar, **debe evaluarse como un widget independiente**.
* No extraer un widget simplemente por reducir el número de líneas. La extracción debe mejorar la responsabilidad, reutilización, legibilidad o aislamiento de la sección.
* No crear widgets independientes para fragmentos triviales que solo añadan indirección innecesaria.

### Criterio para decidir

Antes de crear un método `_buildX()` o un widget nuevo, evaluar:

| Situación                                                           | Preferencia                                |
| ------------------------------------------------------------------- | ------------------------------------------ |
| Fragmento pequeño y exclusivo del widget actual                     | Método privado                             |
| Sección visual pequeña y simple                                     | Método privado o widget, según legibilidad |
| Sección grande o compleja                                           | Widget independiente                       |
| Tiene estado propio                                                 | Widget independiente                       |
| Tiene lógica o configuración propia significativa                   | Widget independiente                       |
| Puede reutilizarse en otra pantalla/componente                      | Widget independiente                       |
| Es un componente visual del Design System                           | Widget independiente                       |
| Solo agrupa unas pocas líneas sin aportar una responsabilidad clara | Mantener inline                            |

### Ejemplo

Evitar que un componente termine creciendo así:

```dart
Widget build(BuildContext context) {
  return Column(
    children: [
      _buildHeader(),
      _buildSearch(),
      _buildFilters(),
      _buildContent(),
      _buildFooter(),
    ],
  );
}

Widget _buildHeader() {
  // implementación extensa
}

Widget _buildSearch() {
  // implementación extensa
}

Widget _buildFilters() {
  // implementación extensa
}

Widget _buildContent() {
  // implementación extensa
}

Widget _buildFooter() {
  // implementación extensa
}
```

Cuando estas secciones tienen suficiente complejidad o responsabilidad, preferir:

```dart
Widget build(BuildContext context) {
  return Column(
    children: const [
      _Header(),
      _Search(),
      _Filters(),
      _Content(),
      _Footer(),
    ],
  );
}
```

Cada widget debe tener una responsabilidad clara y mantenerse lo más independiente posible.

### Reutilización dentro del Design System

Si una sección inicialmente fue creada para un solo componente pero posteriormente se identifica que puede ser útil en otros componentes, **extraerla como widget reutilizable** en lugar de duplicar su implementación.

Por ejemplo:

```dart
class _ProductSummary extends StatelessWidget {
  const _ProductSummary();
}
```

puede mantenerse privado mientras solo pertenezca a un componente.

Si posteriormente se necesita en varios componentes:

```dart
class TemgicProductSummary extends StatelessWidget {
  const TemgicProductSummary();
}
```

debe convertirse en un componente reutilizable y ubicarse en la sección correspondiente del Design System.

### Principio

> **Primero organizar por responsabilidad; después por reutilización.**

No todo `_buildX()` es una mala práctica. El objetivo es evitar widgets monolíticos donde métodos privados terminan funcionando como componentes independientes sin ser tratados como tales.
