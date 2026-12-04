---
description: "Flujo de consumo de API con temgic_core (Result) en Temgic POS."
applyTo: "lib/features/**"
---

# 🧠 API Flow (Clean Architecture)

Cuando se solicite consumir un endpoint, implementar el flujo completo:

```text
UseCase → Repository → Datasource → API
```

---

# 📦 Reglas generales

- Arquitectura limpia (presentation, domain, data).
- El **Repository** es el intermediario; no saltarse capas.
- El **Datasource** trabaja con **Model → JSON** usando `TmApiClient`.
- El **Repository** convierte **Model → Entity** (y viceversa) y envuelve la
  llamada con `tmHandleRepositoryCall`.
- El **UseCase** trabaja solo con **Entities** y retorna `TmResult<T>`.
- Modelos/DTOs en `data/models`, mappers en `data/mappers`, entidades en
  `domain/entities`.
- Los DTOs concentran `fromJson`/`toJson`; las entidades no conocen el formato
  externo. La conversión DTO → Entity (y viceversa) se hace con un mapper
  explícito (composición, no herencia).
- Las Entities implementan `Equatable` con todos sus campos en `props`.
- Dinero: enteros en unidad mínima (COP = pesos enteros); nunca `double` para
  cálculos monetarios críticos.
- Cada feature tiene su propio datasource, repository y modelos. No importar
  `data/` de otra feature; si necesita datos, usar un contrato de `domain/`.
- Si una feature tiene subdominios internos, organiza datasources, models,
  mappers y repositories en `data/<subdominio>/`. No crear una feature por
  endpoint ni duplicar capas.

---

# Result y errores

Importar de `temgic_core`:

- `TmResult<T>` / `TmSuccess<T>` / `TmError<T>`.
- `TmFailure` y subtipos (`TmServerFailure`, `TmConnectionFailure`, ...).
- `tmHandleRepositoryCall` (mapea excepciones → failures).

Las excepciones son **técnicas**; el usuario solo ve `failure.userMessage`
(mensaje controlado). Nunca mostrar `exception.toString()`.

---

# Ejemplo — Repository

```dart
Future<TmResult<List<Order>>> getOrders() {
  return tmHandleRepositoryCall(
    operation: 'Get orders',
    action: () async {
      final models = await _datasource.getOrders();
      return models.map((model) => model.toEntity()).toList();
    },
  );
}
```

# Ejemplo — UseCase

```dart
class GetOrdersUseCase implements TmUseCase<List<Order>, TmNoParams> {
  GetOrdersUseCase({required OrderRepository repository}) : _repository = repository;

  final OrderRepository _repository;

  @override
  Future<TmResult<List<Order>>> call(TmNoParams params) => _repository.getOrders();
}
```

# Ejemplo — Datasource

```dart
class OrderDatasourceImpl implements OrderDatasource {
  OrderDatasourceImpl({required TmApiClient apiClient}) : _apiClient = apiClient;

  final TmApiClient _apiClient;

  @override
  Future<List<OrderModel>> getOrders() async {
    final response = await _apiClient.getJson('/Orders');
    return (response['items'] as List<dynamic>)
        .map((json) => OrderModel.fromMap(json as Map<String, dynamic>))
        .toList();
  }
}
```

---

# Encriptación / auth de requests

`temgic_core` ya **no** incluye un servicio de encriptación (se removió por ser
específico de una app). Si una app necesita encriptar payloads, lo implementa en
su propia capa y lo inyecta vía DI.

---

# Antes de implementar

1. Buscar métodos similares en la feature (o crearla).
2. Reutilizar entidades existentes; no duplicar modelos.
3. Revisar si ya existe un Mapper.
4. Revisar el registro de DI.
5. Mantener el estilo del proyecto.
