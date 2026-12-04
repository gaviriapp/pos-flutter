---
description: "Reglas de formularios: FormGroup, mapper, params y separación de la UI."
applyTo: "lib/**/presentation/**"
---

# 🧾 Formularios (reactive_forms)

Un formulario es una unidad independiente de la UI. El widget no construye el
`FormGroup`, no valida reglas de negocio y no mapea valores: solo renderiza,
bindea y dispara la acción.

Referencia: feature `auth` de `massy_merchant_flutter`
(`login_form_controller.dart`, `login_form_mapper.dart`, `login_params.dart`).

---

# Estructura

Cada feature tiene sus propios formularios:

```text
presentation/
├── forms/
│   ├── <entity>_form_controller.dart
│   ├── <entity>_form_mapper.dart
│   ├── <entity>_params.dart
│   └── forms.dart
├── pages/
└── widgets/
```

Ejemplo real:

```text
features/products/presentation/forms/
├── product_form_controller.dart
├── product_form_mapper.dart
├── product_params.dart
└── forms.dart
```

No compartir un `FormGroup` entre features. Lo compartido entre features vive
en `lib/shared/forms/`.

Si la feature tiene varios subdominios, agrupa los forms dentro de
`presentation/forms/<subdominio>/`; no crees una feature por form.

---

# Nombres

- Entidades que cruzan features: específicas del dominio (`Product`,
  `ProductCategory`). Evitar `Category` como entidad: colisiona con `Category`
  de Flutter.
- Artefactos locales de la feature: cortos, porque la carpeta da contexto
  (`CategoryFormController`, `CategoryParams`, `CategoryFormDialog`).
- Params: `<Entity>Params` (`ProductParams`, `CategoryParams`).

---

# Responsabilidades

## Form controller

- `static FormGroup build({...})`.
- Define controles, tipos, valores iniciales y validadores.
- Recibe la entidad inicial para edición: `build(product: product, ...)`.
- Las reglas cruzadas, la validación dinámica y la inicialización de
  `FormArray` viven aquí.
- Expone constantes para los nombres de control.
- No importa widgets ni copy de UI.

## Form mapper

- `static <Entity>Params? fromForm(FormGroup form, {...})`.
- Extrae, normaliza (`trim`) y convierte tipos.
- Devuelve `null` si no puede construir params válidos.
- No conoce widgets, BLoC ni APIs.

## Params

- Objeto inmutable que consume el BLoC/UseCase.
- Sin `FormGroup`, controles ni lógica de UI.
- Nombre `<Entity>Params`, no `<Entity>FormData`.
- Vive junto al form que lo produce:
  `presentation/forms/<entity>_params.dart`.
- Si dos forms/features lo comparten o el dominio lo consume, moverlo a
  `domain/params/` o a un contrato compartido; no duplicar.
- No importar params de `presentation/` desde `domain/`.

## UI

- Crea el form llamando al controller en `initState`.
- Libera el form en `dispose`.
- Usa `ReactiveForm` + `formControlName`.
- Los mensajes de validación (copy) viven en la UI.
- Habilita el submit con `ReactiveFormConsumer` (o un stream con `initialData`).
- Al guardar: `markAllAsTouched()`, `if (invalid) return`, mapper, callback.
- Usa las constantes del controller, no strings sueltos.

## BLoC

- Recibe `Params`, nunca `FormGroup`.
- No importa `reactive_forms`.
- La UI mapea antes de `add(Evento(params))`.

---

# Reglas

- **Prohibido** construir el `FormGroup` dentro del `State` del widget.
- **Prohibido** mapear el form a params dentro de la UI.
- **Prohibido** poner reglas de negocio en `validationMessages`; ahí solo va el
  copy del error.
- El controller puede validar formato/obligatoriedad; las invariantes del
  negocio también deben protegerlas el dominio.
- Un form pequeño sigue el mismo patrón; no hay excepción por tamaño.
- Un form por archivo de controller.
- No reutilizar el `FormGroup` de otra pantalla; construir uno nuevo.
- Los params de un form no se guardan en una carpeta `params/` separada; son
  parte de la unidad del form.

---

# Tipos de control

- `TmNumberInput` entero → `FormControl<int>`.
- `TmNumberInput` decimal → `FormControl<double>`.
- Evitar `FormControl<num>`: no tiene accessor y falla al convertir.
- `TmDropdown` usa `TmSelectItem` con `int`; si el id de dominio es `String`,
  el controller/mapper adapta el id, no la UI.

---

# Errores de servidor

- El BLoC expone los errores de campo en su estado.
- La UI (o un helper del form) los aplica:

  ```dart
  control
    ..setErrors({'server': message})
    ..markAsTouched();
  ```

- Limpiar los errores `server` antes de una nueva validación.
- Referencia: `bill_payment_form_error_helper.dart` de `massy_merchant_flutter`.

---

# FormArray / campos dinámicos

- El controller expone helpers para construir, agregar y quitar grupos.
- La UI solo renderiza el `FormArray` y llama a los helpers.
- Referencia: `register_step2_form_controller.dart` y
  `bill_payment_form_controller.dart` de `massy_merchant_flutter`.

---

# Checklist

- [ ] ¿El `FormGroup` está fuera del widget?
- [ ] ¿El controller recibe los valores iniciales de edición?
- [ ] ¿Los nombres de control son constantes?
- [ ] ¿El params vive junto al form que lo produce?
- [ ] ¿El mapper hace `trim`/conversión y puede devolver `null`?
- [ ] ¿El form se libera en `dispose()`?
- [ ] ¿El submit usa `ReactiveFormConsumer` o `initialData`?
- [ ] ¿Los mensajes de validación son solo copy?
- [ ] ¿El BLoC recibe `Params` y no `FormGroup`?
