# Checklist: agregar un componente a Temgic UI

> Aplica a cualquier componente nuevo del paquete. Mantén el orden y no saltes pasos.

## 0. ¿Pertenece al DS?

Antes de continuar, revisa el alcance del paquete (`AGENTS.md`, sección
«Alcance del paquete» y `PENDING_REMOVAL.md`): si el componente es una
pantalla/flujo con copy o semántica de negocio (pago, tickets/órdenes, menú,
turnos...) o un modelo de negocio, **no va en Temgic UI**: impleméntalo en la
app/feature correspondiente.

## 1. Reutilizar antes de crear

- Revisa `.ai/components_catalog.md`.
- Si Flutter ya lo resuelve (Row, Column, Wrap, Divider, SizedBox...), **no crees un wrapper**:
  usa los tokens del tema (`TmSpacing`, `TmRadius`, `TmSizes`, `TmShadows`) directamente.
- Si existe un componente parecido, evalúa extenderlo antes de crear otro.

## 2. Definir

- Nombre de clase `TmX` y archivo `tm_x.dart` (snake_case con prefijo `tm_`).
- Sección: `lib/src/components/<seccion>/` (buttons, inputs, selection, search_filters,
  display, feedback, layout, navigation, overlay, files...). Si no encaja, propón una sección.
- ¿Es **form-capable**? Es decir, ¿puede vivir dentro de un formulario y producir un valor?
  Si sí, debe soportar modo plano **y** reactive (paso 3).
- Modelos compartidos en `models/` (ej. `TmSelectOption<T>`, `TmFileItem`, `TmNavigationItem`).
- Enums de variantes con nombre `TmXVariant`, `TmXSize`, `TmXStatus`...

## 3. Implementar

- Doc comment de clase con descripción y un ejemplo de uso (`## Ejemplo:`).
- **Solo tokens del tema**: `TmTheme.of(context)`, `TmSpacing`, `TmRadius`, `TmSizes`, `TmShadows`.
  Nada de colores/medidas hardcodeadas; el dark mode sale gratis.
- Tipografía con `tm.textTheme.*` (nunca TextStyles inline).
- **Form-capable**:
  - `TmFieldBinding<T>` + `TmFieldLayout` (label arriba, helper/error abajo).
  - Params: `formControl`, `formControlName`, `validationMessages`, `showErrors`,
    `value`/`onChanged` (plano), `enabled`, `errorText` (plano).
  - El binding hace `markAsTouched()` al cambiar y calcula el error del control.
  - El componente no crea `FormGroup`, no valida reglas de negocio ni mapea
    params; eso vive en la app.
  - Si usas callbacks no nulables, envuélvelos para adaptarlos a `ValueChanged<T?>?`.
- Si necesitas inyectar algo para tests, usa `@visibleForTesting` en un servicio interno
  (no agregues params de override a la API pública).
- Si el componente abre overlays, reutiliza `TmDialog`, `TmBottomSheet` o `TmPopupMenuButton`.

## 4. Exportar

- Agrega el `export` en `lib/temgic_ui.dart` dentro de su sección (orden alfabético).

## 5. Widgetbook

- Use case en `example/lib/widgetbook/directories/<seccion>.dart` con knobs.
- Enums con `context.knobs.object.dropdown`; para valores nulos usa
  `context.knobs.objectOrNull.dropdown` (nunca `options: [null, ...]` con `object.dropdown`).
- Si el componente es interactivo, el demo debe permitir probar sus estados
  (default, disabled, error, loading...).

## 6. Tests

Carpeta `test/components/<seccion>/`. Cubre al menos:

- Render y variantes/estados (colores con un tema custom si aplica).
- Interacción (taps/callbacks).
- Reactive: binding con `FormControl`, error después de `markAsTouched()`
  (sin `updateValueAndValidity`, para cubrir el caso real) y disabled desde el control.
- Tokens: que un color custom del tema se aplique al componente.

## 7. Verificar

```bash
dart format .
flutter analyze
flutter test
```

- Si el cambio es **solo documentación** (`*.md`, `.ai/`), no hace falta analyze ni test.

## 8. Documentar

- Agrega la fila del componente en `.ai/components_catalog.md`
  (`Componente | Para qué sirve | Sección | Form`).
