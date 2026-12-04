---
description: "Reglas de estado local / de presentación (setState y ValueNotifier)."
applyTo: "lib/**/presentation/**"
---

# 🧩 Estado local (UI)

Se usa **flutter_bloc** para flujos complejos (ver `bloc_rules.md`). Para el
estado **local de una pantalla o widget** se siguen estas reglas.

---

# Regla principal: acotar el rebuild

Un `setState` reconstruye el widget y **todo su subárbol**. Evitar `setState`
alto en el árbol cuando el estado solo afecta a una parte pequeña.

Antes de usar `setState`, preguntarse: **¿qué necesita reconstruirse?**

| Caso | Solución |
| --- | --- |
| El estado solo lo usa un widget pequeño | Extraer ese widget como `StatefulWidget` (el `setState` reconstruye solo él). |
| El estado debe quedarse en la pantalla (o compartirse) | `ValueNotifier` / `ChangeNotifier` + `ValueListenableBuilder` / `ListenableBuilder` **solo alrededor del subárbol afectado**. |
| Flujo con múltiples pasos / orquestación | BLoC/Cubit (ver `bloc_rules.md`). |

---

# ValueNotifier / ChangeNotifier

- Crear el notifier como campo del `State` y **dispose** en `dispose()`.
- Envolver **solo** el widget afectado con `ValueListenableBuilder` (o
  `ListenableBuilder` para `ChangeNotifier`).
- Para colecciones, asignar una **copia inmutable** para disparar el listener:

  ```dart
  _quantities.value = {..._quantities.value, id: quantity};
  ```

- El resto de la pantalla **no** se reconstruye.

## Ejemplo

```dart
class _SalesPageState extends State<SalesPage> {
  final ValueNotifier<int> _deliveryType = ValueNotifier(1);
  final ValueNotifier<Map<String, int>> _quantities = ValueNotifier(const {});

  @override
  void dispose() {
    _deliveryType.dispose();
    _quantities.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PosPageLayout(
      main: ValueListenableBuilder<Map<String, int>>(
        valueListenable: _quantities,
        builder: (context, quantities, _) => ProductGrid(quantities: quantities),
      ),
      // ...
    );
  }
}
```

---

# setState

- Permitido para estado **puramente local** de un widget pequeño, donde el
  rebuild acotado no es un problema.
- Evitar `setState` en un widget raíz que reconstruya listas/grids/secciones no
  relacionadas.
- Un `setState` por cambio lógico.

Los formularios no usan `setState` para validez/errores: usan `FormGroup` y
`ReactiveFormConsumer` (ver `.ai/form_rules.md`).

---

# Antes de agregar estado

1. ¿Es local de un widget o compartido?
2. ¿Qué subárbol necesita reconstruirse?
3. ¿Se puede acotar con un widget stateful o un notifier?
4. Si es un flujo complejo, ¿debe ser un BLoC?
