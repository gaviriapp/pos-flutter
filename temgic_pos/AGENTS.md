# AGENTS.md

> Guía de trabajo para agentes de IA en **Temgic POS** (app Flutter, solo web).

## Convenciones del proyecto

La carpeta `.ai/` contiene las reglas de arquitectura y diseño. Leer los archivos
aplicables **antes de modificar código o crear archivos**:

| Archivo | Alcance |
| --- | --- |
| `.ai/project_architecture.md` | Feature First + Clean Architecture, estructura de `lib/` y por feature, flujo UI → API. |
| `.ai/navigation.md` | Navegación con GoRouter, shell con AppBar fijo, `routeName`, `goNamed`/`pushNamed`. |
| `.ai/ui_guidelines.md` | Diseño de interfaces, reutilización de componentes y composición. |
| `.ai/theme_rules.md` | Tema, tokens (`temgic_ui`), dark mode y espaciado. |
| `.ai/dependency_injection.md` | Registro de dependencias con GetIt (`tmSl` / `tmRegisterCore`). |
| `.ai/api_rules.md` | Flujo UseCase → Repository → Datasource e integración con `temgic_core`. |
| `.ai/bloc_rules.md` | Gestión de estado con flutter_bloc. |
| `.ai/form_rules.md` | Formularios: controller, mapper, params y separación de la UI. |
| `.ai/state_rules.md` | Estado local/UI: `setState` acotado, `ValueNotifier` + `ValueListenableBuilder`, `dispose`. |

Regla base: **reutilizar antes de crear**. Revisar `temgic_ui` (componentes y
tema) y las utilidades de `temgic_core` antes de añadir algo nuevo.

## Paquetes compartidos

- **`temgic_core`**: infraestructura (Result, errores, API, red, storage, DI,
  utilidades). Se agrega como dependencia cuando se necesite.
- **`temgic_ui`**: design system (tema, tokens y componentes visuales genéricos).
  Se agrega cuando se necesite UI. Los flujos y pantallas propias del POS viven
  en la feature correspondiente (`presentation/`), no en `temgic_ui`.

Se agregan **a medida que se usan**; no antes.

## Arquitectura

- **Feature First + Clean Architecture**: cada feature contiene solo las capas
  que necesita (`data`, `domain`, `presentation`) y `di`.
- `products`, `categories` y `combos` son features top-level. La sección
  "Catálogo" del sidebar es solo navegación, no una feature ni una carpeta.
- Una feature puede tener subdominios internos (ej. `reports`: ventas, cierres
  de caja, productos más vendidos). Se organizan por capa y luego por
  subdominio; no se crean features separadas hasta que tengan autonomía real.
- `products` es dueña de `Product`; otras features (`sales`, `combos`) la
  consumen solo por `domain/`.
- Entidades que cruzan features: nombres específicos (`Product`,
  `ProductCategory`); evitar `Category` por colisión con Flutter.
- Formularios: `presentation/forms/` (controller + mapper + params); la UI solo
  bindea y dispara. Ver `.ai/form_rules.md`.
- Flujo obligatorio, sin saltar capas:
  **UI → Bloc/Cubit → UseCase → Repository → Datasource → API**.
- Fronteras entre features: se integra por contratos de dominio; nunca importar
  `data/` ni `presentation/` de otra feature.
- Entidades puras (sin `fromJson`); DTOs y mappers viven en `data/`. Dinero en
  enteros (unidad mínima), nunca `double` para cálculos críticos.
- Testing (cuando exista infra): dominio unit sin Flutter, adaptadores de
  integración y flujos críticos widget/e2e. Ver `.ai/project_architecture.md`.
- Estado con **flutter_bloc** (Bloc para flujos complejos, Cubit para estados
  simples).
- Formularios con **reactive_forms** bajo el patrón de `.ai/form_rules.md`.
- Errores con `TmResult` / `TmFailure` de `temgic_core`; nunca se muestran
  errores crudos al usuario.
- Navegación con **GoRouter** (shell con AppBar fijo). Ver `.ai/navigation.md`.

## Composición de widgets

- **Nada de widgets en métodos ni en variables**: prohibido `_buildX()` o
  `final foo = SomeWidget(...)`. Cada sección es una clase widget propia.
- Si un widget crece, extraerlo a **su propio archivo**; no acumular pantallas
  enteras en un solo archivo.
- Detalle en `.ai/ui_guidelines.md`.

## Plataforma

- La app es **solo web**. No agregar manejo responsive ni ramas por plataforma
  salvo que se pida explícitamente.

## Comandos

- `flutter pub get` — resolver dependencias.
- `flutter analyze` — análisis estático.
- `flutter test` — ejecutar pruebas.
- `dart format .` — formatear código (ancho 120 desde `analysis_options.yaml`).

## Notas

- No editar archivos generados a mano.
- Los secretos y credenciales nunca se suben al repositorio.
- Si el cambio es solo documentación (`*.md`, `.ai/`), no hace falta analyze ni test.
