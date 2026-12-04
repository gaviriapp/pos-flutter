# Temgic POS

POS web (Flutter) para restaurante: Mesas, Vender y Turno.

## Stack

- Flutter (solo web) · Dart ^3.13
- `go_router` (navegación), `flutter_svg`
- `temgic_core` (infraestructura: Result, API, storage, DI) y `temgic_ui`
  (design system) como paquetes compartidos por ruta.
- Lints: `very_good_analysis`.

## Arquitectura

**Feature First + Clean Architecture.** La fuente de verdad es
[`.ai/project_architecture.md`](.ai/project_architecture.md); las reglas
operativas para agentes están en [`AGENTS.md`](AGENTS.md) y el resto de `.ai/`:

| Documento | Alcance |
| --- | --- |
| [`.ai/project_architecture.md`](.ai/project_architecture.md) | Features, capas, fronteras, entidades/DTOs, testing, antipatrones. |
| [`.ai/api_rules.md`](.ai/api_rules.md) | Flujo UseCase → Repository → Datasource → API con `TmResult`. |
| [`.ai/bloc_rules.md`](.ai/bloc_rules.md) | Estado con `flutter_bloc`. |
| [`.ai/state_rules.md`](.ai/state_rules.md) | Estado local (`setState`, `ValueNotifier`). |
| [`.ai/navigation.md`](.ai/navigation.md) | GoRouter, shell y registro de pantallas. |
| [`.ai/dependency_injection.md`](.ai/dependency_injection.md) | GetIt (`tmSl`) y DI por feature. |
| [`.ai/theme_rules.md`](.ai/theme_rules.md) | Tema y tokens de `temgic_ui`. |
| [`.ai/ui_guidelines.md`](.ai/ui_guidelines.md) | UI, composición de widgets y design system. |

Features: `tables`, `sales`, `cash_register`, `auth`. `reports` y `catalog`
conservan su código, sin ruta en el shell por ahora.

## Comandos

```sh
flutter pub get        # dependencias
flutter analyze        # análisis estático
dart format .          # formato (120 columnas desde analysis_options)
flutter run -d chrome  # correr en el navegador
```
