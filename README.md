# Temgic POS

Monorepo de **Temgic POS**, un punto de venta (POS) para restaurante hecho con
**Flutter Web**. La aplicación que se ejecuta y se despliega es **`temgic_pos`**;
`temgic_core` y `temgic_ui` son librerías compartidas que consume esa app.

> **Versión requerida: Flutter 3.47.9 (Dart 3.13.7).**
> El repositorio está fijado con FVM en [`.fvmrc`](.fvmrc). No uses una versión
> anterior: el código usa características de Dart 3.13 y el proyecto declara
> `sdk: ^3.13.3`.

---

## 1. ¿Qué es este proyecto?

Temgic POS es una aplicación **solo web** para operar un restaurante:

- **Mesas**: salón, mesas y cuentas.
- **Vender**: carrito, cobros y tipos de pedido.
- **Turno**: apertura, cierre y movimientos de caja.
- **Catálogo**: productos, categorías y combos.
- **Reportes**: ventas, cierres de caja y productos más vendidos.
- **Configuración**: negocio, métodos de pago, usuarios/permisos, impresión,
  facturación electrónica y operación del POS.

**Estado actual:** la app es principalmente **UI con datos mock**. Todavía no
hay backend conectado: `initializeDependencies()` solo registra el logger. Las
carpetas `data/` y `domain/` que existen son la base para conectar la API más
adelante (ver [`.ai/api_rules.md`](temgic_pos/.ai/api_rules.md)).

### Si vienes de backend

| Concepto Flutter/Dart | Equivalente mental |
| --- | --- |
| Dart | El lenguaje (similar a TypeScript/Java moderno). |
| Flutter | El framework de UI; compila a JavaScript para correr en el navegador. |
| `pubspec.yaml` | `package.json` / `requirements.txt` / `pom.xml`. |
| `flutter pub get` | `npm install` / `pip install`. |
| `fvm` | `nvm` / `pyenv`: fija la versión del SDK por repositorio. |
| `lib/` | `src/` del proyecto. |
| `build/` | `dist/` (artefactos generados, no se editan). |
| `.dart_tool/` | Caché local de dependencias y build. |
| `main.dart` | Punto de entrada (`main()`). |
| `flutter run -d chrome` | Levantar el servidor de desarrollo en el navegador. |
| `flutter build web` | Generar el build de producción. |

No necesitas Node.js, npm, Android Studio ni Xcode para este proyecto: es
**solo web** y se ejecuta en Chrome o Edge.

---

## 2. Estructura del repositorio

```text
pos/
├── .fvmrc                  # Versión de Flutter fijada: 3.47.9
├── .fvm/                   # SDK local instalado por FVM (generado, no se versiona)
├── .vscode/                # Configuración de VS Code (launch + ruta del SDK)
├── temgic_pos/             # ★ APP PRINCIPAL (Flutter Web)
├── temgic_core/            # Librería compartida: infraestructura
└── temgic_ui/              # Librería compartida: design system
```

### 2.1 `temgic_pos/` — la app principal

Es la única carpeta que produce una aplicación ejecutable. Aquí vive el POS.

```text
temgic_pos/
├── lib/
│   ├── main.dart           # Punto de entrada: inicializa DI y arranca la app
│   ├── app/                # Configuración global
│   │   ├── di/             # Registro de dependencias (GetIt) y mocks
│   │   ├── router/         # GoRouter, shell y rutas de configuración
│   │   └── theme/          # Tema de la app (basado en temgic_ui)
│   ├── features/           # Módulos de negocio (Feature First)
│   └── shared/             # Código transversal propio del POS
├── assets/                 # Fuentes (Poppins) e imágenes
├── web/                    # HTML/manifest del build web (no suele tocarse)
├── .ai/                    # Reglas de arquitectura y diseño para agentes/equipo
├── AGENTS.md               # Guía operativa del proyecto
└── pubspec.yaml            # Dependencias y configuración de Flutter
```

**Features actuales** (`lib/features/`):

| Carpeta | Responsabilidad |
| --- | --- |
| `auth/` | Login y registro inicial (UI). |
| `tables/` | Salón, mesas y configuración de mesas. |
| `sales/` | Vender, carrito y cobros adicionales; consume los tipos de pedido. |
| `cash_register/` | Turno/caja: apertura, cierre y movimientos. |
| `products/` | CRUD y consulta de productos. |
| `categories/` | CRUD de categorías. |
| `combos/` | CRUD de combos (compone productos). |
| `reports/` | Reportes de ventas, cierres y productos más vendidos. |
| `business/` | Datos del negocio, contacto y logo. |
| `payment_methods/` | Administración de métodos de pago. |
| `access_control/` | Usuarios, roles y permisos. |
| `printing/` | Impresoras, recibo de venta y comanda de cocina. |
| `electronic_invoicing/` | Facturación electrónica (UI con mocks). |
| `order_types/` | Tipos de pedido y su habilitación. |
| `settings/` | Páginas de configuración pendientes de promover a feature. |

Cada feature usa **solo las capas que necesita**:

```text
features/<feature>/
├── data/            # DTOs, datasources, mappers y repository implementations
├── domain/          # Entidades, contratos de repositorio y use cases
├── presentation/    # Pages, widgets, forms, models y estado (Bloc/Cubit)
└── di/              # Registro de dependencias de la feature
```

No todas las features tienen las cuatro carpetas todavía; es intencional.

### 2.2 `temgic_core/` — infraestructura compartida

Librería **sin UI**. Contiene lo transversal a las apps de Temgic:

```text
temgic_core/lib/src/
├── result/       # TmResult, TmSuccess, TmError (patrón Result)
├── errors/       # TmFailure, TmFailureType y excepciones
├── services/     # Cliente API (Dio), red, storage seguro, auth local, notificaciones
├── di/           # GetIt (tmSl) y bootstrap (tmRegisterCore)
├── forms/        # Utilidades para reactive_forms
├── i18n/         # Mensajes de error ES/EN
├── usecases/     # Contrato base TmUseCase
├── utils/        # Extensiones de int, num y String
└── data/         # Helper tmHandleRepositoryCall
```

Se consume como dependencia local:

```yaml
temgic_core:
  path: ../temgic_core
```

### 2.3 `temgic_ui/` — design system compartido

Librería de **tema y componentes visuales genéricos**, reutilizables por
cualquier app de Temgic. No contiene lógica de negocio del POS.

```text
temgic_ui/lib/src/
├── foundations/  # Tema, colores, tipografía, espaciado, radios y sombras
└── components/   # buttons, inputs, selection, search_filters, display,
                  # feedback, layout, navigation, overlay, files, payment...
```

- `lib/temgic_ui.dart`: exports públicos que consume la app.
- `example/`: **widgetbook** con un caso de uso por componente.
- `test/`: tests por sección.
- `.ai/components_catalog.md`: inventario de componentes disponibles.

### 2.4 Carpetas y archivos de soporte

| Ruta | Para qué sirve |
| --- | --- |
| `.fvmrc` | Fija Flutter **3.47.9** para todo el repo. |
| `.fvm/` | SDK local y caché de FVM. **Generado**, está en `.gitignore`; no se edita ni se sube. |
| `.vscode/` | `launch.json` (ejecutar la app) y `settings.json` (ruta del SDK de FVM). |
| `temgic_pos/.ai/` | Fuente de verdad de arquitectura, navegación, tema, DI, API, BLoC, formularios y estado. |
| `temgic_ui/.ai/` | Catálogo de componentes y checklist para crear componentes nuevos. |
| `AGENTS.md` | Reglas de trabajo para agentes de IA (dentro de `temgic_pos` y `temgic_ui`). |
| `build/`, `.dart_tool/` | Artefactos/caché generados. No se editan ni se versionan. |
| `pubspec.lock` | Versiones exactas resueltas de dependencias. |

### 2.5 Cómo encaja todo

```text
temgic_pos  (app: pantallas, features, router, DI)
   ├── usa temgic_ui    → tema, tokens y componentes visuales
   └── usa temgic_core  → Result, errores, API, storage, DI, utilidades
```

Flujo obligatorio dentro de una feature:

```text
UI → Bloc/Cubit → UseCase → Repository → Datasource → API
```

Las dependencias apuntan al dominio y las implementaciones concretas se
conectan por DI. Regla clave: **reutilizar antes de crear**.

---

## 3. Requisitos

- **Windows 10/11**, macOS o Linux. Los pasos de abajo usan Windows/PowerShell.
- **Git** (para clonar): <https://git-scm.com/download/win>
- **Chrome** o Edge actualizado.
- **~3 GB libres** (el SDK de Flutter pesa ~2.5 GB).
- **VS Code** (recomendado, no obligatorio) con la extensión **Flutter**:
  <https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter>
- **No** necesitas Android Studio, Xcode, Node.js ni un backend para arrancar.

---

## 4. Instalación paso a paso (recomendada: FVM)

FVM permite tener Flutter **3.47.9** solo para este repositorio sin cambiar la
versión global de tu máquina. Es el método que usa el proyecto.

### 4.1 Instalar FVM

Abre **PowerShell como administrador** e instala FVM con Chocolatey:

```powershell
choco install fvm -y
```

Si no tienes Chocolatey, instálalo primero desde
<https://chocolatey.org/install> y vuelve a ejecutar el comando anterior.

Cierra y abre una terminal nueva y verifica:

```powershell
fvm --version
```

> Alternativa si ya tienes Dart instalado: `dart pub global activate fvm`.
> Asegúrate de que la carpeta de binarios globales de Dart esté en el `PATH`.

### 4.2 Instalar la versión del proyecto

Desde la **raíz del repositorio** (la carpeta que contiene `.fvmrc`):

```powershell
cd C:\ruta\a\pos
fvm install
fvm use 3.47.9
```

- `fvm install` lee `.fvmrc` y descarga **Flutter 3.47.9**. La primera vez tarda
  varios minutos.
- `fvm use 3.47.9` crea el enlace local `.fvm/flutter_sdk` que usa el proyecto.

Verifica que la versión sea la correcta:

```powershell
fvm flutter --version
```

Debe imprimir algo como:

```text
Flutter 3.47.9 • channel stable
Tools • Dart 3.13.7
```

> Si ves `Flutter 3.32.0` o `Dart 3.8.0`, estás usando el Flutter global, no el
> del proyecto. Usa siempre `fvm flutter ...` dentro de este repositorio.

### 4.3 Preparar el entorno web

```powershell
fvm flutter config --enable-web
fvm flutter doctor
```

`flutter doctor` puede mostrar advertencias de Android/iOS: **ignóralas**. Para
este proyecto lo importante es que detecte Flutter y Chrome. Puedes comprobar
los dispositivos disponibles con:

```powershell
fvm flutter devices
```

Debe aparecer `Chrome (web)`.

### 4.4 Descargar dependencias

```powershell
cd temgic_pos
fvm flutter pub get
```

Esto equivale a un `npm install`: descarga los paquetes de `pubspec.yaml` y
resuelve las dependencias locales `temgic_core` y `temgic_ui` por ruta.

### 4.5 Ejecutar la app

```powershell
fvm flutter run -d chrome
```

- La primera ejecución descarga artefactos del SDK web y puede tardar varios
  minutos.
- Chrome se abre automáticamente con la app.
- En la terminal: `r` recarga en caliente, `R` reinicia y `q` sale.

La ruta inicial es **`/login`**. Como la autenticación aún es UI con mocks,
puedes entrar con **cualquier usuario y contraseña no vacíos**; al enviar el
formulario navega a `/tables`.

### 4.6 Ejecutar desde VS Code (opcional)

1. Abre **la raíz del repo** (`pos`), no solo `temgic_pos`, para que VS Code
   tome `.vscode/settings.json` y `launch.json`.
2. Instala la extensión **Flutter** y recarga la ventana.
3. Verifica en la barra inferior que el SDK sea **3.47.9** (ruta
   `.fvm/versions/3.47.9`).
4. Presiona **F5** y elige la configuración **Temgic POS (Debug)**. Si te pide
   dispositivo, selecciona **Chrome**.

---

## 5. Compilar para producción

El proyecto es **solo web**: no genera APK, EXE ni app de iOS. El comando de
build es:

```powershell
cd temgic_pos
fvm flutter build web --release
```

El resultado queda en:

```text
temgic_pos/build/web/
```

Esa carpeta es el artefacto que se publica en cualquier hosting estático
(Nginx, S3, Firebase Hosting, Vercel, etc.). **No abras `index.html` con doble
clic**: Flutter Web necesita servirse por HTTP.

Para probar el build localmente, puedes usar cualquier servidor estático. Por
ejemplo, si tienes Python:

```powershell
cd temgic_pos\build\web
python -m http.server 8080
```

Luego abre <http://localhost:8080>.

> Si la app se publica en una subruta (ej. `https://dominio.com/pos/`), compila
> con `--base-href /pos/`:
> `fvm flutter build web --release --base-href /pos/`.

---

## 6. Alternativa: instalar Flutter sin FVM

Si prefieres no usar FVM, instala manualmente **exactamente Flutter 3.47.9**:

1. Descarga el ZIP de **Flutter 3.47.9 (stable)** para Windows desde
   <https://docs.flutter.dev/release/archive>.
2. Extráelo en una ruta sin espacios ni permisos de administrador, por ejemplo
   `C:\src\flutter`.
3. Agrega `C:\src\flutter\bin` a la variable `Path` del usuario.
4. Abre una terminal **nueva** y verifica:

   ```powershell
   flutter --version
   ```

   Debe mostrar **3.47.9** y **Dart 3.13.7**.

5. Ejecuta:

   ```powershell
   cd C:\ruta\a\pos\temgic_pos
   flutter config --enable-web
   flutter pub get
   flutter run -d chrome
   ```

> **Importante:** si tu Flutter global es anterior (por ejemplo 3.32.0, con Dart
> 3.8), el proyecto fallará con un error de versión de SDK
> (`requires SDK version ^3.13.3`). En ese caso instala 3.47.9 o usa FVM.
>
> Si usas VS Code con Flutter manual, cambia `dart.flutterSdkPath` en
> `.vscode/settings.json` a `C:\\src\\flutter` (o elimina esa línea).

En el resto de la guía, reemplaza `fvm flutter` por `flutter` y `fvm dart` por
`dart`.

---

## 7. Comandos útiles

Ejecuta estos comandos **dentro de `temgic_pos/`** salvo que se indique otra cosa:

| Comando | Qué hace |
| --- | --- |
| `fvm flutter pub get` | Descarga/resuelve dependencias. |
| `fvm flutter run -d chrome` | Levanta la app en Chrome con hot reload. |
| `fvm flutter build web --release` | Genera el build de producción en `build/web`. |
| `fvm flutter analyze` | Análisis estático y lints. |
| `fvm dart format .` | Formatea el paquete actual (ancho 120 desde `analysis_options.yaml`). |
| `fvm flutter test` | Ejecuta los tests del paquete actual (`temgic_core` y `temgic_ui` tienen tests; la app aún no). |
| `fvm flutter clean` | Limpia artefactos de build. |
| `fvm flutter pub upgrade` | Actualiza dependencias dentro de los rangos permitidos. |

Para el **widgetbook** del design system:

```powershell
cd temgic_ui\example
fvm flutter pub get
fvm flutter run -d chrome
```

---

## 8. Problemas comunes

| Síntoma | Causa / solución |
| --- | --- |
| `fvm: command not found` | FVM no está en el `PATH`. Cierra y abre la terminal, o reinstala con Chocolatey. |
| `The current Dart SDK version is 3.8.0 ... requires ^3.13.3` | Estás usando el Flutter global antiguo. Ejecuta `fvm flutter ...` o instala 3.47.9. |
| `fvm flutter` usa una versión equivocada | Ejecuta `fvm use 3.47.9` en la raíz del repo y revisa `.fvmrc`. |
| Chrome no aparece en `flutter devices` | Instala Chrome y ejecuta `fvm flutter config --enable-web`. |
| El puerto está ocupado | Usa otro puerto: `fvm flutter run -d chrome --web-port 8080`. |
| La primera ejecución tarda mucho | Es normal: descarga artefactos web del SDK. |
| `index.html` en blanco al abrirlo directo | Flutter Web requiere HTTP. Usa `flutter run` o sirve `build/web` con un servidor estático. |
| `flutter doctor` marca Android/iOS | Ignóralo: este proyecto es solo web. |
| Aviso `Wasm dry run succeeded` al compilar | Es informativo, no un error. El build termina con `✓ Built build\web`. |

---

## 9. Arquitectura y convenciones (resumen)

La fuente de verdad está en
[`temgic_pos/.ai/project_architecture.md`](temgic_pos/.ai/project_architecture.md).
Lo esencial:

- **Feature First + Clean Architecture**: cada feature agrupa sus capas
  (`data`, `domain`, `presentation`, `di`).
- **Flujo obligatorio**: `UI → Bloc/Cubit → UseCase → Repository → Datasource → API`.
  No se saltan capas.
- **Fronteras**: una feature no importa `data/` ni `presentation/` de otra;
  se integra por contratos de dominio.
- **Estado**: `flutter_bloc` (Bloc para flujos complejos, Cubit para estados
  simples) es la arquitectura objetivo; todavía no está agregado al
  `pubspec.yaml` porque la app aún es UI con mocks.
- **Formularios**: `reactive_forms` con controller + mapper + params fuera del
  widget (ver `.ai/form_rules.md`).
- **Navegación**: `go_router` con shell y AppBar fijo (ver `.ai/navigation.md`).
- **DI**: GetIt mediante `tmSl` de `temgic_core` (ver
  `.ai/dependency_injection.md`).
- **Errores**: `TmResult` / `TmFailure`; nunca se muestran errores crudos.
- **Dinero**: enteros en la unidad mínima, nunca `double` para cálculos
  críticos.
- **UI**: reutilizar `temgic_ui` antes de crear componentes nuevos.
- **Plataforma**: solo web; no agregar ramas responsive por plataforma salvo
  que se pida.

Documentación por paquete:

- [Temgic POS](temgic_pos/README.md): features, stack y comandos.
- [Temgic Core](temgic_core/README.md): Result, API, storage, DI y logging.
- [Temgic UI](temgic_ui/README.md): tema, componentes y widgetbook.

Reglas detalladas para agentes/equipo:

- [`temgic_pos/AGENTS.md`](temgic_pos/AGENTS.md)
- [`temgic_pos/.ai/`](temgic_pos/.ai/)
- [`temgic_ui/AGENTS.md`](temgic_ui/AGENTS.md)
- [`temgic_ui/.ai/components_catalog.md`](temgic_ui/.ai/components_catalog.md)
