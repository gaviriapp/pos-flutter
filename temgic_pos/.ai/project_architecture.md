---
description: "Arquitectura general de Temgic POS (fuente de verdad)."
applyTo: "**"
---

# 🏗️ Arquitectura del Proyecto

**Feature First + Clean Architecture.**

Antes de implementar cualquier funcionalidad, analizar cómo está organizada la
feature y reutilizar lo existente.

---

# Estructura

```text
lib/
│
├── app/          # configuración y estado global (router, theme, di)
├── features/     # módulos de la aplicación (por capacidad de negocio)
├── shared/       # recursos propios reutilizables de la app (si hacen falta)
└── main.dart
```

No crear carpetas adicionales salvo que sea realmente necesario.

---

# ¿Qué es una feature?

Una **feature** es una capacidad funcional cohesionada que aporta valor
identificable al negocio, con propósito y reglas o flujos propios. Puede abarcar
varias pantallas, estados y casos de uso; también puede tener una sola pantalla.

**No son equivalentes:** feature ≠ pantalla ≠ widget ≠ endpoint ≠ tabla ≠
entidad.

Heurísticas para decidir:

1. ¿Describe una capacidad del negocio en lenguaje funcional? («registrar una
   venta», «administrar catálogo»).
2. ¿Tiene reglas, flujos, permisos o evolución relativamente independientes?
3. ¿Agrupa de forma cohesionada una o varias pantallas y acciones?
4. ¿Se puede mantener sin modificar indiscriminadamente otros módulos?

No hace falta responder «sí» a todas. Evitar tanto una feature por pantalla
como una feature gigante para todo el POS.

## Features actuales

| Sección (UI) | Feature | Ruta | Notas |
| --- | --- | --- | --- |
| Mesas | `tables` | `/tables` | Salón/mesas y configuración de mesas (tab Mesas de Operación del POS) |
| Vender | `sales` | `/sales` | Carrito es **submódulo** de `sales`; también configura cobros adicionales (tab de Operación del POS) |
| Configuración > Operación del POS > Tipos de pedido | `order_types` | Tab de `/settings/config/pos-operation` | Definición y habilitación de tipos de pedido; `sales` los consumirá por dominio |
| Turno | `cash_register` | `/cash_register` | Apertura/cierre/movimientos |
| Reportes | `reports` | `/settings/reports/sales`, `/settings/reports/cash-closures`, `/settings/reports/top-products` | Ventas (dashboard + detalle), cierres de caja y productos más vendidos |
| Configuración > Datos del negocio | `business` | `/settings/config/business` | Perfil comercial, contacto y logo del negocio |
| Configuración > Métodos de pago | `payment_methods` | `/settings/config/payment-methods` | Administración de métodos; el checkout los consumirá por dominio |
| Configuración > Usuarios y permisos | `access_control` | `/settings/config/users-permissions` | Usuarios, roles y permisos dinámicos; `auth` sigue siendo sesión/login |
| Configuración > Impresión | `printing` | `/settings/config/printing` | Impresoras, recibo de venta y comanda de cocina con vista previa; pendiente lógica real |
| Facturación Electrónica > Resumen y Documentos | `electronic_invoicing` | `/settings/electronic-invoicing/summary`, `/settings/electronic-invoicing/documents` | Conexión, emisión, numeración/cupo y resolución de documentos (UI con mocks) |
| Catálogo > Productos | `products` | `/settings/products` | CRUD y consulta de productos; dominio compartido con ventas |
| Catálogo > Categorías | `categories` | `/settings/categories` | CRUD de categorías |
| Catálogo > Combos | `combos` | `/settings/combos` | CRUD de combos; compone productos y precios propios |
| Login y registro | `auth` | `/login`, `/register` | Login y configuración inicial de 3 pasos (UI); backend de sesión/permisos pendiente |

`settings` se mantiene temporalmente como contenedor de las páginas de
configuración pendientes de separar (sanidad, facturación electrónica, etc.).
Cada página que adquiera formulario, reglas o API propias se promueve a feature
top-level.

Las pantallas de configuración con tabs, como **Operación del POS** e
**Impresión**, son shells de navegación y se componen en
`app/router/settings/`. Cada tab vive en su feature dueña: Mesas → `tables`,
Tipos de pedido → `order_types`, Cobros adicionales → `sales`, e Impresión
(impresoras, recibo y comanda) → `printing`. No se crea una feature para la
pantalla de tabs.

Elementos que **no** son features por sí mismos:

- `catalog` → sección del sidebar, no una feature ni una carpeta de código.
- Operación del POS → shell de configuración con tabs, no una feature.
- Detalle de producto / crear producto → pantallas y flujos de `products`.
- Botón, modal, campo monetario → widgets (`temgic_ui` o
  `presentation/widgets/` de la feature).
- Producto, cliente, mesa → entidades; existe feature solo si se administran
  (`customers` cuando haya gestión real de clientes).
- API de productos → data source de `products`.

## Evolución de límites

Comenzar con módulos cohesionados; dividir una feature cuando surjan flujos
autónomos, equipos distintos o reglas complejas, y fusionar las separadas
artificialmente. **Criterio final:** proteger las reglas del negocio, no
maximizar el número de carpetas.

---

# Secciones del sidebar vs features

Las secciones del sidebar (Catálogo, Reportes, Configuración...) son solo
navegación. No son features ni carpetas de código.

Una sección puede agrupar varias features top-level. La sección Catálogo
agrupa `products`, `categories` y `combos`, pero cada una tiene su propio
`data/`, `domain/`, `presentation/` y, cuando haga falta, `di/`.

No crear una feature `catalog` solo porque existe la sección Catálogo.

---

# Fronteras entre features

- Una feature puede **necesitar** datos de otra solo a través de contratos de
  dominio (entidades/interfaces) o de un servicio de aplicación que orqueste.
- **Prohibido** importar `data/` o `presentation/` de otra feature (DTOs,
  datasources, BLoCs, widgets internos).
- Ejemplo: `sales` consume productos publicados por `products`, pero no importa
  sus widgets, BLoCs ni modelos HTTP.
- Compartir UI ⇒ `temgic_ui` (genérico) o `shared/` (transversal del POS con uso
  real). Reglas de negocio nunca viven en widgets compartidos.

---

# Organización por feature

```text
feature/
├── data/
│   ├── datasources/
│   ├── mappers/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── presentation/
│   ├── bloc/
│   ├── forms/
│   ├── pages/
│   └── widgets/
└── di/
```

Cada feature contiene **solo las capas que necesita**; las carpetas vacías no
son un requisito.

---

# Submódulos internos de una feature

Una feature puede tener varios **subdominios internos** cohesionados que
todavía no justifican una feature aparte. Ejemplo: `reports` con ventas,
cierres de caja y productos más vendidos.

La organización es **capa primero, subdominio después**:

```text
feature/
├── data/
│   ├── <subdominio>/
│   └── shared/
├── domain/
│   ├── <subdominio>/
│   └── shared/
├── presentation/
│   ├── bloc/
│   │   └── <subdominio>/
│   ├── forms/
│   │   └── <subdominio>/
│   ├── models/
│   │   └── <subdominio>/
│   ├── pages/
│   │   └── <subdominio>/        # opcional si hay muchas páginas
│   └── widgets/
│       ├── <subdominio>/
│       └── shared/
└── di/
    └── <feature>_di.dart
```

Reglas:

- No crear `feature/<subdominio>/data`, `feature/<subdominio>/domain` y
  `feature/<subdominio>/presentation` mientras el subdominio no sea una
  feature. Eso duplica capas y reintroduce los grupos de features.
- `shared/` de una capa solo para código usado por 2+ subdominios. Si solo lo
  usa uno, vive en ese subdominio.
- Los subdominios no importan `data/` de otro subdominio. La composición de UI
  se hace en `presentation/pages/` o en `presentation/widgets/shared/`; no
  dupliques widgets.
- En fase UI-only se crea solo `presentation/` (pages, models, widgets). No
  crear `data/`, `domain/` ni `bloc/` vacíos.
- Cuando exista lógica, se agregan las capas de forma incremental.

## Cuándo promover un subdominio a feature

Promover a `lib/features/<nueva_feature>/` cuando:

- Tiene API, reglas de negocio o casos de uso propios y complejos.
- Evoluciona con equipo o cadencia independiente.
- Otras features necesitan consumir su dominio directamente.
- Deja de ser una vista/sección y pasa a ser una capacidad autónoma.

Ejemplos:

- `reports` → sigue como una feature con `sales`, `cash_closures` y
  `top_products` internos.
- `catalog` → se disolvió en `products`, `categories` y `combos` porque cada
  uno tenía CRUD/API/dominio propio.
- `sales` → sigue como una feature; el carrito es un submódulo, no una feature.

---

# Flujo de la aplicación

```text
UI
    ↓
Bloc
    ↓
UseCase
    ↓
Repository
    ↓
Datasource
    ↓
API
```

Nunca saltar una capa. Las dependencias de código apuntan hacia el dominio: la
implementación concreta del repository vive en `data` y se conecta por DI.

---

# Responsabilidades

## Data

- Datasources
- Models (DTO) y Mappers
- RepositoryImpl
- Puede depender del dominio; el dominio **no** depende de data.

## Domain

- Entities
- Repository (contratos)
- UseCases
- Debe poder probarse sin Flutter, red ni base de datos. No todo flujo trivial
  necesita una clase de UseCase; usarla cuando encapsule una intención o regla
  significativa.

## Presentation

- Bloc
- UI
- Formularios: controller + mapper + params en `presentation/forms/`
  (ver `.ai/form_rules.md`)
- ViewModels
- El Bloc coordina acciones de UI e invoca UseCases; no conoce HTTP, SQL ni
  serialización JSON.

---

# Entidades, DTOs y modelos

- **Entidad:** concepto del negocio y sus invariantes. No implementa
  `fromJson`, no conoce claves del backend, SQL ni Firebase.
- **DTO / modelo de datos:** contrato de una fuente externa; puede tener
  `fromJson`/`toJson`. Se transforma en entidad con un **mapper explícito**
  (composición, no herencia).
- En objetos simples sin frontera externa ni reglas especiales, duplicar
  clases y mappers solo si aporta; no por reflejo.
- **Dinero:** usar enteros en la unidad mínima (para COP, pesos enteros) o un
  objeto de valor; nunca `double` para cálculos monetarios críticos.

Detalle del flujo API y ejemplos en `.ai/api_rules.md`.

---

# Paquetes compartidos

- **`temgic_core`**: infraestructura transversal (Result, errores, API, red,
  storage, DI, utilidades). Cubre el «core» genérico de errores/red/base de
  datos. Se agrega como dependencia cuando se necesite.
- **`temgic_ui`**: design system (tema, tokens y componentes visuales
  genéricos). Se agrega cuando se necesite UI.
- **`shared/`**: solo lo transversal **propio del POS** con uso real (layout,
  widgets comunes, validadores y utilidades). Si algo se usa en una sola
  feature, vive en la feature. No convertir `shared` en contenedor de todo lo
  reutilizable.
- **`app/di/`**: composition root (bootstrap de `temgic_core` y registro de las
  features) cuando existan servicios que registrar.

Revisar ambos paquetes antes de crear algo nuevo.

---

# Convenciones

- Dependency Injection con GetIt (`tmSl` de `temgic_core`).
- Estado con `flutter_bloc` (Bloc para flujos complejos, Cubit para estados
  simples).
- Formularios con `reactive_forms`: `FormGroup` fuera del widget, mapper y
  params junto al form, y BLoC recibe params (ver `.ai/form_rules.md`).
- Nombres de entidades: específicos del dominio y sin prefijos de sección.
  Evitar `Category` (colisiona con Flutter); usar `ProductCategory`.
- Los artefactos locales de una feature pueden ser cortos porque la carpeta da
  contexto (`CategoryFormController`, `CategoryParams`).
- Navegación con GoRouter (ver `navigation.md`).
- Logging con Talker: `temgic_core` registra y configura el logger
  (`tmRegisterLogging`); la app engancha `TalkerRouteObserver` y usa
  `appLogger` para eventos propios. Ver `navigation.md` y
  `dependency_injection.md`.
- Errores/Resultado con `TmResult` / `TmFailure` de `temgic_core`; nunca se
  muestran errores crudos al usuario.
- La UI/DS sale de `temgic_ui`.
- El Bloc no navega ni ejecuta HTTP/SQL directamente.
- Mantener las features desacopladas entre sí.

---

# Testing

El POS aún no tiene infraestructura de tests; se implementará cuando exista
dominio/adaptadores reales. Reglas desde ya:

- **Domain:** unit tests sin Flutter (reglas y UseCases con repositories fake).
- **Data/adaptadores:** tests de integración (mappers, datasources con clientes
  fake).
- **Flujos críticos:** widget tests / end-to-end cuando el flujo exista.
- La lógica con reglas del negocio debe poder probarse sin Flutter.

---

# Antipatrones (evitar)

- **Feature por página:** `product_list`, `product_detail`, `product_form` como
  features independientes sin autonomía real.
- **Feature por tabla/entidad:** cada entidad de base de datos convertida en
  módulo.
- **Feature por sección del sidebar:** crear `catalog` como feature o carpeta
  de código solo porque el menú tiene una sección Catálogo. Las secciones son
  navegación; las features son capacidades.
- **FormGroup en la UI:** construir, validar o mapear formularios dentro del
  widget.
- **BLoC acoplado a reactive_forms:** recibir `FormGroup` o importar la
  librería en la capa de estado.
- **Params de formulario aislados:** guardar los params en una carpeta
  `presentation/params/` separada del form que los produce.
- **`shared` infinita:** acopla módulos y oculta responsabilidades.
- **Entidad con `fromJson`:** el negocio depende de contratos externos.
- **BLoC omnipotente:** validaciones, HTTP, SQL y lógica de caja mezclados con
  estado de UI.
- **Sobreingeniería CRUD:** capas, interfaces y UseCases vacíos que no aportan.
- **Imports entre features:** `data`/`presentation` de otra feature importados
  directamente.

---

# Antes de implementar

1. Analizar cómo está implementada una feature similar.
2. Reutilizar entidades, use cases y widgets existentes.
3. No introducir patrones nuevos sin solicitarlo explícitamente.
4. Si hay formularios, revisar `.ai/form_rules.md`.

La prioridad siempre es mantener una arquitectura uniforme en todo el proyecto.

---

# Referencias

- [Flutter architectural overview](https://docs.flutter.dev/resources/architectural-overview)
  y [Architecting Flutter apps](https://docs.flutter.dev/app-architecture/guide):
  guías oficiales de Flutter. La organización feature-first + capas y las
  convenciones anteriores son **decisión de equipo**, no imposición del
  framework.
- Guía de arquitectura del equipo (2026-10-18), adaptada a los paquetes
  `temgic_core` / `temgic_ui` de este proyecto.
