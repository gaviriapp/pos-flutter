---
description: "Reglas de navegación con GoRouter para Temgic POS."
applyTo: "lib/**"
---

# 🧭 Navegación (GoRouter)

GoRouter es la única solución de navegación. El router vive centralizado en:

```text
lib/app/router/app_router.dart
```

No crear routers alternativos.

---

# Shells de la aplicación

La app tiene **dos shells top-level** que comparten la barra roja
(`PosTopBar`) y el marco visual (`PosShellFrame`).

## Shell de venta

Las secciones principales viven dentro de un `StatefulShellRoute.indexedStack`.
El `builder` retorna `ShellPage`, que mantiene las tabs de secciones; solo
cambia el `body` (`navigationShell`). El logo flotante se superpone entre la
barra y la card.

Secciones actuales (orden = índice del branch):

1. Mesas → `/tables`
2. Vender → `/sales`
3. Turno → `/cash_register`

El botón de login navega a Mesas (`TablesPage.routeName`).

## Shell de configuración

Es un segundo `StatefulShellRoute.indexedStack`, separado del shell de venta.
No muestra tabs ni logo; la barra superior conserva el usuario y las acciones
**Vender** / **Configuración**. Dentro de la card vive un sidebar accordion
(`TmSidebarAccordion`) a la izquierda y la página activa a la derecha.

Rutas actuales (el orden de `settingsDestinations` define el índice del branch
y el orden del menú):

- Catálogo (sección de navegación):
  - Categorías → `/settings/categories` (`categories`)
  - Productos → `/settings/products` (`products`)
  - Combos → `/settings/combos` (`combos`)
- Reportes:
  - Ventas → `/settings/reports/sales`
  - Cierres de caja → `/settings/reports/cash-closures`
- Configuración:
  - Datos del negocio → `/settings/config/business`
  - Operación POS → `/settings/config/pos-operation`
  - Métodos de pago → `/settings/config/payment-methods`
  - Usuarios y permisos → `/settings/config/users-permissions`
  - Impresión → `/settings/config/printing`
- Sanidad:
  - Sanidad 1 → `/settings/health/1`
  - Sanidad 2 → `/settings/health/2`
- Facturación Electrónica:
  - Resumen → `/settings/electronic-invoicing/summary`
  - Documentos → `/settings/electronic-invoicing/documents`

Los subítems de Sanidad son placeholders temporales hasta definir su estructura
real. Facturación Electrónica inicia con Resumen y Documentos; las siguientes
subsecciones se agregan cuando existan.

`/settings` redirige a la entrada de configuración (`Productos`).

La configuración del menú y las rutas vive en una sola fuente de verdad:

```text
lib/app/router/settings/settings_navigation.dart
```

- `settingsSections`: secciones del sidebar (id, título, icono).
- `settingsDestinations`: opciones del menú (id, sección, label, routeName,
  path y builder).
- `buildSettingsShellBranches()`: genera los branches del shell a partir de
  los destinos.
- `settingsEntryDestination`: destino que abre la acción Configuración.

Las páginas de configuración usan `SettingsPageLayout` o `TmPage.content`.
**No** deben usar `PosPageLayout`: ese layout agrega `posMainTopInset` para el
logo flotante del shell de venta.

El cambio de shell está centralizado en las acciones de `PosTopBar`. Cuando
exista lógica de venta/turno, ahí se agrega el guard que muestra la alerta,
persiste el borrador y navega; al volver, cada página carga sus datos desde el
repositorio local/API.

El shell **no** es responsive (la app es solo web).

`/login` y `/register` son rutas globales, fuera de los shells. `/register` abre
la configuración inicial del negocio (registro por pasos).

---

# Registrar una nueva pantalla

## 1. Crear la página en su feature

La página pertenece a la feature correspondiente y expone un `routeName` único:

```dart
class WalletPage extends StatelessWidget {
  static const routeName = 'wallet';

  const WalletPage({super.key});
  // ...
}
```

## 2. Registrar la ruta en `app_router.dart`

```dart
GoRoute(
  name: WalletPage.routeName,
  path: '/wallet',
  builder: (context, state) => const WalletPage(),
),
```

La ruta debe usar siempre `name: Page.routeName` (no repetir el string).

Navegar **siempre por nombre**:

```dart
context.pushNamed(WalletPage.routeName);
```

Nunca navegar por `path`:

```dart
context.push('/wallet'); // ❌
```

## Opción del shell de configuración

No se registra a mano en `app_router.dart`: agregar la página en su feature y
sumar un `SettingsDestinationConfig` a `settingsDestinations` en
`lib/app/router/settings/settings_navigation.dart`.

```dart
SettingsDestinationConfig(
  id: WalletPage.routeName,
  sectionId: settingsMenuSectionId,
  label: 'Billetera',
  routeName: WalletPage.routeName,
  path: '/settings/wallet',
  builder: (_) => const WalletPage(),
),
```

El sidebar y los branches se generan desde esa lista. Si la opción pertenece a
una sección nueva, agregar también su `SettingsSectionConfig` en
`settingsSections`.

---

# Sección principal vs flujo interno

- **Sección principal** (una pestaña del shell de venta): agregar un
  `StatefulShellBranch` con su `GoRoute` **y** sumar el label en
  `ShellPage._sections`. Cambiar de sección con `goNamed` /
  `navigationShell.goBranch`.
- **Opción de configuración**: agregar el destino en
  `settings_navigation.dart` (el branch y el sidebar se generan solos) y
  navegar con `navigationShell.goBranch` desde el sidebar.
- **Flujo interno** (formulario, detalle, confirmación, pago): `GoRoute` normal;
  continuar con `pushNamed`.
- **Pantalla global** (fuera de los shells): `GoRoute` global (ej. login).

---

# goNamed vs pushNamed vs pop

| Caso | Método |
| --- | --- |
| Cambiar de sección principal | `context.goNamed(...)` |
| Continuar un flujo (empuja en el stack) | `context.pushNamed(...)` |
| Regresar a la pantalla anterior | `context.pop()` |

No usar `goNamed` para regresar cuando `pop()` sea suficiente.

---

# Parámetros

- Datos que forman parte de la identidad de la ruta → `pathParameters`
  (ej. `/orders/:id`).
- Objetos/datos para construir la pantalla → `extra`.
- Para conjuntos de datos relacionados, crear un **ViewModel** en
  `presentation/pages/viewmodels/` y enviarlo por `extra`.

```dart
context.pushNamed(
  OrderDetailPage.routeName,
  extra: OrderDetailVM(orderId: order.id),
);
```

---

# Tipos de página

- Secciones dentro del shell: `NoTransitionPage` si no se quiere animación.
- Pantallas de flujo: `MaterialPage` (con `key: state.pageKey`).

No cambiar arbitrariamente el tipo de página de rutas existentes.

---

# Convenciones

- Utilizar siempre GoRouter.
- Cada página navegable expone `routeName`.
- Navegar por nombre, nunca por path.
- `goNamed` para secciones, `pushNamed` para flujos, `pop` para regresar.
- `extra`/ViewModel para transportar datos.
- Los Bloc **nunca** navegan; la UI navega como respuesta a estados.
- Mantener la estructura del router al agregar rutas.

---

# Logs de navegación

El router registra `TalkerRouteObserver` en una sola línea:

```dart
final GoRouter appRouter = GoRouter(
  observers: [TalkerRouteObserver(appLogger)],
  // ...
);
```

- Cada página debe conservar su `routeName`: es el nombre que aparece en
  consola (`[route] Open route named tables`).
- El observer registra `push`/`pop`. Los cambios de branch de
  `StatefulShellRoute.indexedStack` no generan esos eventos, por eso
  `ShellPage` y `SettingsShellPage` registran el cambio explícitamente.
- Los logs solo se emiten en debug (`kDebugMode`).
