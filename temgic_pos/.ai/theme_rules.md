---
description: "Tema, tokens y dark mode en Temgic POS."
applyTo: "**"
---

# 🎨 Theming (tema y design tokens)

El tema y los tokens viven en **`temgic_ui`**, no en esta app. La app solo
configura el tema una vez en `lib/app/app.dart`.

> Por ahora se usa el **tema Material por defecto** (`ThemeData(useMaterial3: true)`).
> Cuando se agregue `temgic_ui`, se reemplaza por `TmTheme.light()` /
> `TmTheme.dark()` con los colores de marca.

---

# Reglas

- No definir colores, tipografía o medidas sueltas en widgets o features.
- No crear `ThemeData` por feature.
- Leer colores por rol semántico desde el tema:
  `Theme.of(context).colorScheme.<rol>` o `TmTheme.of(context).colors.<rol>`.
- Leer tipografía desde `tm.textTheme.<rol>` (nunca `TextStyle` inline con
  tamaño/fuente).
- Leer espaciado desde `TmSpacing`, radios desde `TmRadius`, tamaños desde
  `TmSizes`, sombras desde `TmShadows`.

---

# Dark mode

Toda la UI debe verse bien en claro y oscuro.

- Nunca colores fijos (`Colors.white`, `Color(0xFF...)`) en widgets.
- Ninguna pantalla asume light mode.
- Verificar ambos modos antes de dar una UI por terminada (cuando se agregue el
  tema de `temgic_ui`).

---

# ¿Dónde va cada cosa?

| Qué | Dónde |
| --- | --- |
| Colores de marca y por modo | `temgic_ui` (`TmColors` / `TmColorScheme`) |
| Construcción de `ThemeData` | `lib/app/app.dart` (con `TmTheme.light()/dark()`) |
| Estilos de texto | `temgic_ui` (`TmTextTheme`) |
| Espaciado / radios / tamaños / sombras | `temgic_ui` (`TmSpacing`, `TmRadius`, `TmSizes`, `TmShadows`) |

---

# Antes de usar un color / crear un estilo

- ¿Existe un token o rol semántico equivalente?
- ¿El color debe adaptarse al tema? → rol semántico del tema.
- ¿Funciona en light y dark?
- ¿Se puede usar `const`?

**Reutilizar antes de crear.**
