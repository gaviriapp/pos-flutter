---
description: "Reglas de UI para Temgic POS."
applyTo: "lib/**/presentation/**"
---

# 🎨 UI Guidelines

Seguir estas reglas al crear o modificar interfaces.

---

# Plataforma

La app es **solo web**. No se implementa manejo responsive ni ramas por
plataforma salvo que se solicite explícitamente.

---

# Componentes

La UI sale del design system **`temgic_ui`** (se agrega como dependencia cuando
se necesite). Antes de crear un widget, revisar si ya existe un componente ahí.

- Preferir componentes de `temgic_ui` (`TmButton`, `TmCard`, `TmInput`, ...).
- `temgic_ui` es solo design system: tema, tokens y componentes visuales
  genéricos. Pantallas y flujos con copy o semántica de negocio (cobro, tickets
  y órdenes, menú, turnos/caja...) y sus modelos se implementan en la feature
  (`presentation/pages|widgets/`), aunque parezcan reutilizables.
- Los widgets exclusivos de una feature permanecen en
  `presentation/widgets/`.
- No mover widgets a `shared` si no tienen reutilización real.

---

# Diseño y tokens

- Usar tokens del tema (`TmTheme.of(context)`, `TmSpacing`, `TmRadius`,
  `TmSizes`, `TmShadows`), nunca colores o medidas hardcodeadas.
- Evitar `Colors.blue` o `TextStyle(fontSize: 20)` si existe un token
  equivalente.
- El dark mode sale gratis si se usan los tokens (ver `theme_rules.md`).

---

# Espaciado

Usar la escala central de espaciado (múltiplos de 8). Evitar valores arbitrarios
como `SizedBox(height: 13)` salvo que el diseño lo exija.

---

# Assets

Nombres **siempre en inglés** y `snake_case`; el nombre describe el contenido
(`assets/images/table_free.png`, `assets/images/cash_register.webp`). No usar
estados sueltos (`libre.png`) ni nombres en español.

---

# Composición

Priorizar widgets pequeños con responsabilidades claras.

- **Nada de widgets en métodos ni en variables**: prohibido `_buildX()` o
  `final foo = SomeWidget(...)`. Cada sección es una clase widget propia.
- Si el widget resultante es sustancial, va en **su propio archivo** dentro de
  la feature correspondiente.
- Si una feature tiene varios subdominios, agrupa widgets en
  `presentation/widgets/<subdominio>/` y usa
  `presentation/widgets/shared/` solo para lo reutilizado.
- Extraer a widget independiente si la sección tiene estado propio,
  configuración significativa o puede reutilizarse.
- No dividir widgets solo por reducir líneas.

---

# Estado y UI

La UI debe:

- Mostrar información.
- Escuchar estados.
- Enviar eventos.
- Ejecutar navegación.

No colocar lógica de negocio ni lógica de formularios dentro de widgets.

---

# Formularios

La UI de un formulario solo:

- Renderiza los campos con `ReactiveForm` + `formControlName`.
- Muestra los mensajes de validación (copy).
- Habilita el submit según la validez (`ReactiveFormConsumer`).
- Ejecuta `markAllAsTouched()`, corta si es inválido, mapea a params y dispara.

No construye el `FormGroup`, no define validadores de negocio y no mapea
valores a params. Esa lógica vive en `presentation/forms/` (controller, mapper
y params) de la feature. Ver `.ai/form_rules.md`.

Una feature no importa widgets de otra feature. Si necesita datos de otra,
usa su `domain/` (entidades/contratos) o recibe los datos ya resueltos.

---

# ViewModels

Usar ViewModels cuando una página agrupe múltiples parámetros para la
presentación. Ubicación: `presentation/pages/viewmodels/`.

- Inmutables.
- Solo datos necesarios para la presentación.
- Sin lógica de negocio.

---

# Const

Usar `const` siempre que sea posible.

---

# Antes de crear un Widget

Verificar: si ya existe en `temgic_ui`, si ya existe en la feature, y si
realmente necesita ser nuevo.

**Reutilizar antes de crear.**
