---
description: "Registro de dependencias con GetIt usando temgic_core."
applyTo: "lib/**"
---

# 🧩 Dependency Injection (DI)

Se usa **GetIt** a través de `temgic_core`:

- Instancia global: `tmSl` (`final GetIt tmSl = GetIt.instance;`).
- Bootstrap de servicios core: `tmRegisterCore(...)`.

---

# Registro por feature

Cada feature registra sus dependencias en **un único archivo**:

```text
lib/features/<feature>/di/<feature>_di.dart
```

Registra únicamente:

- DataSources
- Repositories
- Blocs/Cubits (cuando existan)

Ejemplo:

```dart
void registerWalletDependencies() {
  tmSl
    ..registerLazySingleton<WalletRepository>(
      () => WalletRepositoryImpl(datasource: tmSl<WalletDatasource>()),
    )
    ..registerLazySingleton<WalletDatasource>(
      () => WalletDatasourceImpl(apiClient: tmSl<TmApiClient>()),
    );
}
```

Si la feature tiene subdominios internos, no crees un `di/` por subdominio:
usa un único `di/<feature>_di.dart`. Si un subdominio se promueve a feature,
se lleva su propio `di/`.

---

# Composición temporal sin API

Mientras una feature no tenga API/DI real, el composition root puede inyectar
fixtures (`lib/app/di/mock_fixtures.dart`). Las features no importan `data/` de
otra feature; el composition root sí puede hacerlo.

Cuando exista API, cada feature registra sus dependencias en su
`di/<feature>_di.dart` y el archivo de fixtures se elimina.

---

# UseCases

Los UseCases se registran centralizados (p. ej. en un `use_cases_di.dart` o en el
DI de la feature, según lo defina el proyecto). No duplicar registros.

```dart
tmSl.registerLazySingleton<GetWalletUseCase>(
  () => GetWalletUseCase(repository: tmSl<WalletRepository>()),
);
```

---

# Servicios core

`temgic_core` expone `tmRegisterCore` para registrar sus servicios (API, red,
storage, auth, notificaciones no-op, etc.). Se llama una sola vez al arranque,
antes de registrar features.

---

# Logging

El logger se registra al arranque desde `lib/app/di/di.dart`:

```dart
Future<void> initializeDependencies() async {
  tmRegisterLogging(enabled: kDebugMode, useHistory: false);
}
```

- `enabled: kDebugMode`: en release no se imprimen logs.
- `useHistory: false`: solo consola; no se guarda historial en memoria.
- `appLogger` expone el `Talker` registrado para logs de navegación y eventos
  propios de la app.
- No crear un `Talker` propio en la app: core es dueño de su configuración.

Cuando exista API, `initializeDependencies` llamará a `tmRegisterCore` con el
`baseUrl` y `enableLogging: kDebugMode`. El logger existente se reutiliza.

---

# Antes de registrar

Verificar si el Repository, Datasource, Bloc o UseCase ya existe. No duplicar.
Reutilizar implementaciones existentes.
