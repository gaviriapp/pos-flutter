# Temgic Core

Infraestructura y lógica transversal para las apps de Temgic (Flutter). No
contiene UI: los widgets y el tema viven en `temgic_ui`.

## Features

- **Result pattern**: `TmResult` / `TmSuccess` / `TmError` con `when`.
- **Errores controlados**: fallos con código semántico (`TmFailureType`) y
  mensajes de usuario localizados (ES/EN) separados de los mensajes técnicos.
- **API y red**: `TmApiClient` (Dio) con mapeo de errores tipados y
  `TmNetworkService` con verificación real de internet.
- **Logging**: `tmRegisterLogging` registra Talker para logs de consola;
  `TmApiClient` activa el logging HTTP con `enableLogging`.
- **Seguridad**: `TmSecureStorageService` (Keychain/Keystore).
- **Servicios**: `TmSharedPrefsService` y `TmLocalAuthService` (biometría).
- **Contratos sin UI**: `TmAnalyticsService` y `TmNotificationService` son solo
  interfaces; cada app aporta su implementación. Core incluye
  `TmNoopNotificationService` como fallback.
- **Utilidades**: extensiones de `int`/`String`, `TmDecimalValueAccessor`,
  `TmUseCase` / `TmNoParams` y `tmHandleRepositoryCall`.

## Getting started

```yaml
dependencies:
  temgic_core:
    path: ../temgic_core
```

## Usage

Bootstrap de los servicios core una sola vez al arranque:

```dart
import 'package:temgic_core/temgic_core.dart';

await tmRegisterCore(
  config: const TmCoreConfig(
    baseUrl: 'https://api.temgic.com/',
  ),
);
```

Logs de consola (navegación, eventos de app) sin levantar el resto de core:

```dart
import 'package:flutter/foundation.dart';

tmRegisterLogging(enabled: kDebugMode, useHistory: false);
```

`enabled` es obligatorio para que cada app declare su política de logs.
`tmRegisterCore` reutiliza el logger si ya está registrado. El logging HTTP se
controla aparte con `TmCoreConfig.enableLogging`.

Repositorios: nunca exponen errores crudos.

```dart
Future<TmResult<User>> getUser() {
  return tmHandleRepositoryCall(
    operation: 'Get user',
    action: () async => (await _datasource.getUser()).toEntity(),
  );
}
```

UI: muestra solo `userMessage`; el técnico va al log.

```dart
switch (result) {
  case TmSuccess(:final data):
    render(data);
  case TmError(:final failure):
    tmSl<TmNotificationService>().showError(failure.userMessage);
}
```

Registra tu implementación de notificaciones (antes de `tmRegisterCore`); si no
registras ninguna, core usa un no-op:

```dart
class MyNotificationService implements TmNotificationService {
  @override
  void show(String message, {
    TmNotificationType type = TmNotificationType.info,
    String? title,
    Duration? duration,
  }) {
    // toasts, SnackBar, overlay propio, ...
  }

  @override
  void dismissAll() {}
}

tmSl.registerLazySingleton<TmNotificationService>(MyNotificationService.new);
```

Sobrescribir mensajes con la i18n de la app:

```dart
TmMessages.failures = (type) => switch (type) {
  TmFailureType.connection => LocaleKeys.errors_connection.tr(),
  _ => LocaleKeys.errors_unknown.tr(),
};
```

## Documentación

- Convención de nombres: archivos `tm_*.dart`, clases/tipos `Tm*`.
- Los mensajes por defecto son ES/EN y usan el locale del dispositivo
  (fallback: español).
