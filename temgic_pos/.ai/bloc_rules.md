---
description: "Reglas de gestión de estado con flutter_bloc."
applyTo: "lib/**/presentation/**"
---

# 🧠 Gestión de estado (flutter_bloc)

Se usa **flutter_bloc** como única solución de estado.

---

# Bloc vs Cubit

- **Bloc** (`Bloc` + `Event` + `State`): flujos complejos, múltiples pasos,
  orquestación de UseCases, o cuando convenga un `enum Step`.
- **Cubit**: estados simples (tema, sesión, filtros locales).

No mezclar soluciones alternativas (Provider/GetX/Riverpod).

---

# Estructura

```text
presentation/bloc/
├── <name>_bloc.dart
├── <name>_event.dart
└── <name>_state.dart
```

- Los estados deben ser inmutables (`Equatable` o `copyWith`).
- Un estado inicial explícito.
- Eventos en imperativo/acción; estados descriptivos.
- Si la feature tiene subdominios internos, agrupa los BLoCs en
  `presentation/bloc/<subdominio>/`.

---

# Reglas

- El Bloc **no navega**. Solo emite estados; la UI navega como reacción.
- El Bloc consume **UseCases**, no Datasources ni Repositories directos.
- No lógica de negocio en la UI; la UI solo muestra estados y envía eventos.
- La UI mapea el formulario a un objeto `Params` antes de enviar el evento. El
  BLoC no importa `reactive_forms`, no recibe `FormGroup` y no conoce controles.
- Los errores de validación del servidor se exponen en el estado y la UI los
  aplica al form (ver `.ai/form_rules.md`).
- Manejar loading/error de forma explícita en el estado.
- Errores: convertir `TmFailure` en estado y mostrar `failure.userMessage`.
- Registrar el Bloc/Cubit en el DI de la feature.

---

# Ejemplo — UI

```dart
BlocBuilder<OrdersBloc, OrdersState>(
  builder: (context, state) => switch (state) {
    OrdersLoading() => const Center(child: CircularProgressIndicator()),
    OrdersError(:final message) => Center(child: Text(message)),
    OrdersLoaded(:final orders) => OrdersList(orders: orders),
    _ => const SizedBox.shrink(),
  },
);
```

---

# Antes de crear un Bloc

- ¿Existe ya un Bloc/Cubit con esa responsabilidad?
- ¿Es realmente complejo o basta un Cubit?
- ¿El UseCase necesario ya existe?
