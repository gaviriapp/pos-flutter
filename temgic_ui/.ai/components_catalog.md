# Catálogo de componentes — Temgic UI

> Manual simple: qué componente usar para construir pantallas en las apps de Temgic.
> Flutter provee las primitivas; Temgic UI provee las decisiones de diseño y los
> componentes de producto. Antes de crear algo nuevo, revisa esta lista
> (y `.ai/new_component.md`).

## Cómo construir una pantalla (guía rápida)

```dart
MaterialApp(
  theme: TmTheme.light(fontFamily: 'Lexend'),
  darkTheme: TmTheme.dark(fontFamily: 'Lexend'),
  home: TmPage(                     // página raíz: Scaffold + SafeArea + scroll
    appBar: TmAppBar(title: 'Inicio'),
    child: Column(
      children: [
        TmSection(
          title: 'Resumen',
          child: TmCard(child: Text('Contenido')),
        ),
        TmButton(label: 'Guardar', onPressed: () {}),
      ],
    ),
  ),
)
```

- **Dentro de un shell** (go_router `ShellRoute` con sidebar/bottom bar): usa
  `TmPage.content` (no crea `Scaffold` ni `AppBar`).
- **Formularios**: usa los componentes con `Form = sí` y pásales
  `formControl`/`formControlName` (reactive) o `value`/`onChanged` (plano).
- **Overlays**: `TmDialog`, `TmBottomSheet`, `TmPopupMenuButton`.

## Reglas rápidas

- Usa **tokens del tema** (`TmTheme.of(context)`, `TmSpacing`, `TmRadius`, `TmSizes`,
  `TmShadows`); nunca colores o medidas hardcodeadas. El dark mode sale gratis.
- Los componentes form-capable aceptan **plano y reactive**.
- Los componentes form-capable **no** crean `FormGroup`, no validan reglas de
  negocio ni mapean params; eso vive en la app (ver `.ai/form_rules.md` de
  Temgic POS).
- El tipo del `FormControl` debe coincidir con el accessor: `TmNumberInput`
  entero → `FormControl<int>`; decimal → `FormControl<double>`. Evitar
  `FormControl<num>`.
- No crees wrappers de primitivas de Flutter (Row, Wrap, Divider...).
- Para agregar un componente: `.ai/new_component.md`.

---

## Foundations (tema y tokens)

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmTheme` | Punto de entrada: `TmTheme.of(context)`, `TmTheme.light()/dark()` | — |
| `TmThemeData` | ThemeExtension con `colors`, `textTheme`, `shadows` (fallback incluido) | — |
| `TmColorScheme` | Colores semánticos configurables (primary, success, error, surface, text, border, icon) | — |
| `TmColors` | Paleta base con escalas 100-900 (no usar directo en componentes) | — |
| `TmTextTheme` | Escala tipográfica configurable (display, headings, body, label) | — |
| `TmFontWeights` | Pesos de fuente | — |
| `TmSpacing` | Escala de espaciado (`zero, xxs, xs, sm, md, lg, xl, xxl, xxxl`) | — |
| `TmRadius` | Escala de radios (`zero, xs, sm, md, lg, xl, xxl, full`) | — |
| `TmSizes` | Tamaños de iconos, controles y avatares | — |
| `TmShadows` | Sombras `sm/md/lg` (light/dark) | — |

## Buttons

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmButton` | Botón: primary/secondary/outlined/ghost/danger, tamaños, `loading`, iconos, ancho | no |
| `TmIconButton` | Botón de ícono (ghost por defecto, `shape: circle/square`), tooltip, loading | no |
| `TmButtonVariant` / `TmButtonSize` | Enums compartidos de variante y tamaño | — |

## Inputs (form-capable)

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmInput` | Input de texto base (label/helper/error, maxLength, contador) | sí |
| `TmTextArea` | Área multilínea (min 3 / max 6 por defecto) | sí |
| `TmPasswordInput` | Contraseña con toggle de visibilidad | sí |
| `TmSearchInput` | Búsqueda con ícono y botón limpiar | sí |
| `TmNumberInput` | Numérico (decimales/negativos, formateo) | sí |
| `TmNumericKeypad` | Teclado numérico visual (dígitos, decimal, borrar/limpiar) | no |
| `TmInputDecoration` | Estilos centralizados de inputs (API avanzada) | — |

## Selection (form-capable)

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmCheckbox` | Checkbox con label | sí |
| `TmSwitch` | Switch con label | sí |
| `TmRadio` / `TmRadioGroup` | Radio individual / grupo de opciones | sí |
| `TmDropdown<T>` | Dropdown con look de input | sí |
| `TmSegmentedControl<T>` | Control segmentado (selección única); `bordered` on/off + colores configurables + título | sí |
| `TmMultiSelect<T>` | Selección múltiple (grupo de checkboxes, `List<T>`) | sí |
| `TmPickerField<T>` | Select que abre bottom sheet con la lista | sí |
| `TmDatePicker` / `TmTimePicker` / `TmDateRangePicker` | Fecha (dd/MM/yyyy), hora (12h) y rango, con `clearable` | sí |
| `TmSlider` / `TmRangeSlider` | Barra de valor / rango de valores | sí |
| `TmQuantityInput` | Cantidad con botones `–` / `+` | sí |
| `TmQuantitySelector` | Selector de cantidad `– / n / +` (variantes `outlined`/`solid`); base de `TmQuantityInput` | no |
| `TmSelectItem` | Modelo de opción de selección (`id: int`, `name`, `icon`, `subtitle`, `enabled`) | — |

## Search & Filters

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmSearchBar` | Búsqueda con debounce y clear (sin sugerencias) | no |
| `TmAutocomplete<T>` | Búsqueda con sugerencias (POS): debounce, spinner, estado vacío | no |
| `TmSearchSelect<T>` | Select con búsqueda dentro del bottom sheet | sí |
| `TmFilterChip` | Chip de filtro (seleccionable/removible) | no |
| `TmFilterBar` | Fila de chips + botón "Filtros" + "Limpiar" | no |

## Display

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmCard` | Tarjeta (elevated/outlined/filled, `selected`, `onTap`) | no |
| `TmTable` | Tabla de presentación con columnas proporcionales, striping y selección de fila opcional (`onRowTap`, `selectedRowIndex`, `selectedRowColor`, `selectedRowBorderColor`) | no |
| `TmStatusCard` | Card de estado/información genérica (header + bloque destacado + footer) | no |
| `TmProductCard` | Card de producto (imagen opcional, badges, precio y botón agregar) | no |
| `TmSelectableItemCard` | Tarjeta horizontal seleccionable (regular/compacta, icono/imagen, barra activa y subrayado) | no |
| `TmTicketItem` | Ítem de ticket/comanda (editable con precio o solo lectura para cocina) | no |
| `TmOrderTicket` | Panel de orden/carrito/KDS (header, ítems, nota, desglose de precios y acciones, todos opcionales) | no |
| `TmNote` | Nota / instrucción especial (boxed o inline) para la orden o por ítem | no |
| `TmPerforatedDivider` | Línea punteada (perforación de ticket) | no |
| `TmBadge` | Badge de estado (solid/soft/dot/count, `showDot` para punto + label) | no |
| `TmTag` | Tag de categoría (soft/outlined, icono, remover) | no |
| `TmAvatar` / `TmAvatarGroup` | Avatar (imagen/iniciales/icono + status) / grupo apilado con `+N` | no |
| `TmListTile` | Fila de lista (leading/title/subtitle/trailing, selected, dense, divider) | no |
| `TmStat` | Métrica con delta, tendencia y texto de apoyo | no |
| `TmAccordion` | Secciones expandibles (`collapsedTrailing` para estado a la derecha) | no |
| `TmCarousel` | Carrusel de contenido con dots y autoplay | no |

## Feedback

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmLoading` | Spinner inline con mensaje | no |
| `TmLoadingOverlay` | Overlay de carga a pantalla completa (blur opcional) | no |
| `TmEmptyState` | Estado vacío (icono, título, descripción, acción) | no |
| `TmErrorState` | Estado de error con botón "Reintentar" | no |
| `TmBanner` | Banner info/success/warning/error: plano full-width (`flat`) o tarjeta redondeada (`contained`), acción propia o `actionLabel`, dismiss | no |
| `TmProgressBar` | Barra de progreso lineal (determinate/indeterminate) | no |
| `TmSteps` | Indicador de pasos ("Paso 2 de 3", horizontal/vertical) | no |

## Layout

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmPage` / `TmPage.content` | Página raíz (Scaffold) / contenido embebido en un shell | no |
| `TmSection` | Sección con header (título, subtítulo, trailing) | no |

## Navigation

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmAppBar` | App bar (surface/primary, actions, `bottom` para tabs) | no |
| `TmBottomBar` | Bottom navigation controlado (`selectedIndex` + `onTap`, badges) | no |
| `TmSidebar` | Sidebar expandido o rail (`collapsed`) con badges | no |
| `TmSidebarAccordion` | Sidebar con secciones expandibles (acordeón), submenú y estilos parametrizables | no |
| `TmSidebarSection` / `TmSidebarItem` | Modelos de sección e ítem para `TmSidebarAccordion` | - |
| `TmTabs` | Tabs underline (usable como `TmAppBar.bottom`) | no |
| `TmPagination` | Paginación full (números + ellipsis) o compact ("1 de 10"); opción `solidSelected` para página activa sólida | no |
| `TmNavigationItem` | Modelo de ítem (label, icon, badge, enabled) | — |
| `TmUserStatusBar` | Barra de usuario (estado + nombre + acciones, colores personalizables, variantes) | no |

## Overlay

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmDialog` | Diálogos: `show()`, `showContent()` (sin `IntrinsicWidth`) y `confirm()` (`Future<bool>`, variante danger) | no |
| `TmBottomSheet` | Bottom sheets: `show()` y `actions()` (`TmSheetAction`) | no |
| `TmPopupMenuButton<T>` / `TmMenuItem<T>` | Menú de acciones (icono, danger, disabled) | no |

## Payment

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmPaymentMethodTile` | Tile seleccionable de método de pago (ícono, nombre, subtítulo) | no |
| `TmPaymentMethodSelector` | Selector de método de pago (`column`/`wrap`/`grid`), devuelve el `id` | sí |
| `TmPaymentSummary` | Resumen de cobro (recibido, cambio, saldo) reutilizando `TmTicketSummaryRow` | no |
| `TmPaymentDialog` | Cobro: total, métodos, recibido/cambio, teclado visual fijo (`fillHeight`) y acciones; embebible o `.show()` | no |
| `TmPaymentResult` | Modelo devuelto por `TmPaymentDialog` (total, `methodId`, recibido, cambio) | — |

## Files (form-capable)

| Componente | Para qué sirve | Form |
| --- | --- | --- |
| `TmFileUpload` | Adjuntar archivos (picking con `file_picker` y validaciones) | sí |
| `TmFilePickerService` | Picking programático de archivos/imágenes (devuelve `TmFileItem`) | — |
| `TmImagePicker` | Imágenes (cámara/galería con sheet, thumbnails) | sí |
| `TmFilePreview` | Fila de archivo (thumbnail/icono, nombre, tamaño, remover) | no |
| `TmUploadProgress` | Progreso de subida por archivo (estados, cancelar/reintentar) | no |
| `TmFileItem` / `TmUploadStatus` / `formatTmFileSize` | Modelo de archivo, estado de subida y helper de tamaño | — |
| `TmImageSource` | Origen de imagen (`camera`/`gallery`) | — |

---

## Notas

- **Dark mode**: automático con los tokens del tema (no requiere código extra).
- **iOS (Files)**: cada app debe agregar `NSCameraUsageDescription` y
  `NSPhotoLibraryUsageDescription` en su `Info.plist` si usa `TmImagePicker`.
- **Fuente**: cada app define su familia en su `pubspec.yaml` y la pasa a
  `TmTheme.light(fontFamily: '...')`.
- **Form-capable**: soportan `formControl`/`formControlName` + `validationMessages`/`showErrors`.
