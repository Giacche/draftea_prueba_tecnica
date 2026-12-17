<div align="center">

# 🎴 Pokédex

**Flutter · iOS · Android · Web** — una Pokédex sobre [PokéAPI](https://pokeapi.co/) pensada para funcionar bien sin conexión.

![Flutter](https://img.shields.io/badge/Flutter-3.50.3-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.14.3-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/estado-Cubit-5C6BC0)
![DB](<https://img.shields.io/badge/offline-Drift%20(SQLite)-003B57?logo=sqlite&logoColor=white>)
![Tests](https://img.shields.io/badge/tests-192%20passing-2E7D32)
![Lint](https://img.shields.io/badge/lint-very__good__analysis-1E88E5)

<img src="docs/screenshots/android-list-light.png" width="23%" alt="Listado en modo claro" />
<img src="docs/screenshots/android-detail-light.png" width="23%" alt="Detalle de Charizard" />
<img src="docs/screenshots/android-detail-evolution-light.png" width="23%" alt="Stats y cadena evolutiva" />
<img src="docs/screenshots/android-search-dark.png" width="23%" alt="Búsqueda en modo oscuro" />

</div>

---

## 📑 Índice

1. [Qué es](#-qué-es)
2. [Funcionalidades](#-funcionalidades)
3. [Capturas](#-capturas)
4. [Cómo correr](#-cómo-correr)
5. [Arquitectura](#-arquitectura)
6. [Offline y caché](#-offline-y-caché-en-detalle)
7. [UI, responsive y tema](#-ui-responsive-y-tema)
8. [Stack y decisiones](#-stack-y-decisiones)
9. [Endpoints de PokéAPI](#-endpoints-de-pokéapi)
10. [Calidad, tests y CI](#-calidad-tests-y-ci)
11. [Cómo usé IA](#-cómo-usé-ia-en-esta-prueba)
12. [Preguntas de la prueba (1–9)](#preguntas)

---

## 🧭 Qué es

Resolución de la prueba técnica de **Senior Mobile Engineer Flutter**: una app que lista los Pokémon de PokéAPI con paginación, muestra su detalle y sigue siendo usable sin conexión, con **Cubit** como gestor de estado, layouts adaptables por ancho, soporte de landscape y despliegue en iOS, Android y Web desde un único código.

El foco está puesto en el criterio de ingeniería más que en la cantidad de pantallas: capas con responsabilidades claras, errores tipados, una política de caché explícita y tests donde está el riesgo. Las decisiones y sus trade-offs están razonados al final, en las [9 preguntas](#preguntas).

---

## ✨ Funcionalidades

> **¿Por qué hay más de lo que pedía la prueba?**
>
> La consigna pedía un listado paginado, un detalle y soporte offline. Esa base está resuelta y es lo primero que hay que mirar. Después sumé búsqueda, filtros, favoritos, especie con cadena evolutiva, color dinámico y selector de tema por tres motivos:
>
> 1. **Poner a prueba la arquitectura.** Una estructura por capas se justifica cuando absorbe cambios. Cada extra entró con las mismas piezas (caso de uso, repositorio, datasource, Cubit) sin tocar lo anterior, y es la mejor evidencia de que escala.
> 2. **Cubrir los casos que aparecen en una app real.** Búsqueda y favoritos obligan a pensar datos propios del usuario frente a caché regenerable, y la cadena evolutiva obliga a combinar varios endpoints con fallos parciales. Son decisiones que un listado simple no toca.
> 3. **Mostrar criterio de producto.** Un Pokédex que solo lista se siente incompleto: poder encontrar un Pokémon, guardarlo y navegar a sus evoluciones es lo que haría el usuario enseguida.
>
> Lo agregado no desplazó lo pedido: cada extra tiene tests, respeta las mismas reglas de capas y sus trade-offs están razonados en las [preguntas](#preguntas) (por ejemplo, por qué la búsqueda solo cubre lo ya descargado).

| Área                  | Qué hace                                                                                                                                                                          |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 📜 **Listado**        | Scroll infinito de a 20, skeletons, estados _loading / error / empty_, pull-to-refresh y precarga de la página siguiente antes de llegar al final                                 |
| 🔍 **Búsqueda**       | Por nombre o número, sobre los Pokémon ya descargados (se leen de SQLite, sin red), instantánea y offline; espera 500 ms de pausa al escribir                                     |
| 🏷️ **Filtros**        | Por tipo o por favoritos (mutuamente excluyentes), combinables con el texto de búsqueda                                                                                           |
| ❤️ **Favoritos**      | Persistidos en SQLite, con corazón en cards y detalle                                                                                                                             |
| 🧬 **Detalle**        | Arte oficial, tipos, altura, peso, habilidades, stats base con total, descripción de la Pokédex, categoría y hábitat                                                              |
| 🔗 **Evoluciones**    | Cadena evolutiva navegable (lineal o en abanico para casos como Eevee) con el nivel o condición de cada paso                                                                      |
| 📶 **Offline**        | Lo ya visto se guarda en Drift y se sirve sin red con un aviso; al volver la conexión el listado se recupera solo sin perder las páginas cargadas; nunca se tapa un 404 con caché |
| 🎨 **Color dinámico** | Las cards se tiñen con la paleta del arte de cada Pokémon; el detalle usa un degradé por tipo                                                                                     |
| 🌗 **Tema**           | Claro, oscuro o del sistema, con selector en la barra y preferencia persistida                                                                                                    |
| 🌍 **Idiomas**        | Español e inglés con `gen-l10n`                                                                                                                                                   |
| 🖥️ **Responsive**     | 3 layouts por ancho (compact / medium / expanded con master-detail) y landscape sin overflow                                                                                      |
| 🌐 **Web**            | URLs reales (`/`, `/pokemon/25`), deep link, hover, teclado y arrastre con mouse                                                                                                  |

---

## 📸 Capturas

Tomadas en un emulador Android (Pixel 10 Pro).

|                          Listado · claro                          |                         Listado · oscuro                         |                         Búsqueda · oscuro                          |
| :---------------------------------------------------------------: | :--------------------------------------------------------------: | :----------------------------------------------------------------: |
| <img src="docs/screenshots/android-list-light.png" width="240" /> | <img src="docs/screenshots/android-list-dark.png" width="240" /> | <img src="docs/screenshots/android-search-dark.png" width="240" /> |

|                           Detalle · claro                           |                          Detalle · oscuro                          |                               Stats y evolución                               |
| :-----------------------------------------------------------------: | :----------------------------------------------------------------: | :---------------------------------------------------------------------------: |
| <img src="docs/screenshots/android-detail-light.png" width="240" /> | <img src="docs/screenshots/android-detail-dark.png" width="240" /> | <img src="docs/screenshots/android-detail-evolution-light.png" width="240" /> |

**Landscape** — el grid recalcula columnas y la búsqueda ocupa todo el ancho:

<img src="docs/screenshots/android-landscape-light.png" width="640" alt="Listado en horizontal" />

**Web** — en pantallas anchas (≥ 1024 px) el layout pasa a master-detail y la URL queda sincronizada con el Pokémon elegido; en tablet la grilla suma columnas:

<img src="docs/screenshots/web-desktop-detail.png" width="720" alt="Master-detail en escritorio" />

<img src="docs/screenshots/web-tablet-list.png" width="360" alt="Listado en tablet" />

---

## 🚀 Cómo correr

### Requisitos

- Flutter `3.50.3` / Dart `3.14.3`. El repo trae `.fvmrc`; con [fvm](https://fvm.app) alcanza con `fvm use` y anteponer `fvm` a los comandos.
- No hace falta ninguna variable de entorno ni clave de API.

### Comandos

```bash
flutter pub get

flutter run                       # mobile (simulador, emulador o dispositivo)
flutter run -d chrome             # web
flutter build web --release       # build de producción para web
flutter build apk --release       # APK
```

El código generado (`*.g.dart`, `*.freezed.dart`, `injection.config.dart`, l10n) **está versionado**, así que se puede correr directo. Para regenerarlo:

| Comando        | Qué hace                             |
| -------------- | ------------------------------------ |
| `make get`     | `flutter pub get`                    |
| `make gen`     | `build_runner` + `gen-l10n`          |
| `make analyze` | `flutter analyze`                    |
| `make format`  | `dart format` sobre `lib` y `test`   |
| `make test`    | `flutter test --coverage`            |
| `make web`     | `flutter run -d chrome`              |
| `make clean`   | limpia y vuelve a bajar dependencias |

Con fvm, pasar los ejecutables: `make gen FLUTTER="fvm flutter" DART="fvm dart"`.

### Configuración por `--dart-define`

Todas son opcionales y tienen valor por defecto:

| Variable          | Default                     | Para qué                                                              |
| ----------------- | --------------------------- | --------------------------------------------------------------------- |
| `API_BASE_URL`    | `https://pokeapi.co/api/v2` | Apuntar a otra instancia o a un host inalcanzable para probar offline |
| `SPRITE_BASE_URL` | CDN de sprites de PokéAPI   | Cambiar el origen de las imágenes                                     |
| `CONNECT_TIMEOUT` | `10` (s)                    | Timeout de conexión                                                   |
| `RECEIVE_TIMEOUT` | `10` (s)                    | Timeout de respuesta                                                  |
| `LOG_HTTP_BODY`   | `true`                      | Loguea el cuerpo de las respuestas en debug; `false` lo silencia      |

Ejemplo para probar el modo sin conexión en Chrome:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:1/api/v2
```

### Probar offline

1. Abrir la app con red y recorrer 2–3 páginas del listado y algunos detalles.
2. Cortar la red (modo avión, o _Offline_ en las DevTools de Chrome) y reiniciar.
3. El listado y los detalles ya visitados aparecen con el aviso «datos guardados»; un detalle nunca visitado muestra un error con reintento.

### Íconos y splash

Se generan desde `pubspec.yaml` con `flutter_launcher_icons` y `flutter_native_splash`:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

> El proyecto iOS usa solo Swift Package Manager. Después de regenerar el splash hay que borrar el `ios/Podfile` que vuelve a crear y las líneas de xcconfig de Pods que agrega.

### Web: assets de la base de datos

Drift en web usa `web/sqlite3.wasm` y `web/drift_worker.js`, versionados junto al lockfile (`sqlite3 3.9.3`, `drift 2.36.0`). Si se actualizan esos paquetes hay que bajar los assets de la misma versión desde sus releases.

---

## 🏗️ Arquitectura

**Feature-first + Clean Architecture + MVVM**, con el Cubit como ViewModel. Las dependencias apuntan siempre hacia abajo y cada frontera es una interfaz inyectada.

```mermaid
flowchart TD
    subgraph P[presentation]
        W[Page / Widget] --> C[Cubit + State freezed]
    end
    subgraph D[domain · Dart puro]
        U[UseCase] --> RI[[Repository interface]]
    end
    subgraph DA[data]
        R[RepositoryImpl] --> RDS[RemoteDataSource · Dio]
        R --> LDS[LocalDataSource · Drift]
    end
    C --> U
    RI -.implementa.- R
    RDS --> API[(PokéAPI)]
    LDS --> DB[(SQLite)]
```

### Reglas de capas

- `domain` no importa Flutter, Dio ni Drift: entidades, interfaces y casos de uso.
- `data` es el único lugar que conoce Dio y Drift; sus datasources lanzan solo `AppException`.
- `presentation` solo conoce casos de uso y estados; los widgets no tienen lógica, delegan en el Cubit.
- Los repositorios son los únicos con `try/catch`: traducen excepciones a `Failure`, reportan y aplican la política de caché.

### Modelo de errores

Dos niveles, para que ninguna excepción cruce a la UI:

```mermaid
flowchart LR
    DIO[DioException / Drift error] -->|datasource| AE[AppException<br/>Network · Server · NotFound · Cache · Parsing]
    AE -->|repository| F[Failure<br/>Network · Server · NotFound · Cache · Unknown]
    F --> RES[Result&lt;T&gt;]
    RES --> CUBIT[Cubit] --> UI[switch exhaustivo en la UI]
```

### Flujo de la lista paginada

```mermaid
sequenceDiagram
    participant UI
    participant Cubit
    participant Repo as RepositoryImpl
    participant Net as Remote (Dio)
    participant DB as Local (Drift)
    UI->>Cubit: loadMore()
    Cubit->>Repo: getPage(offset, limit)
    Repo->>Net: GET /pokemon?limit&offset
    alt respuesta OK
        Net-->>Repo: página
        Repo-->>DB: upsert (sin bloquear)
        Repo-->>Cubit: Success(isFromCache: false)
    else sin red / timeout
        Repo->>DB: leer ventana por position
        DB-->>Repo: ítems del rango
        Repo-->>Cubit: Success(isFromCache: true)
    end
    Cubit-->>UI: nuevo State
```

### Inyección de dependencias

`get_it` + `injectable` registran datasources, repositorios, casos de uso y cubits contra sus interfaces. Los cubits de lista, favoritos, búsqueda y tema viven **por encima del router**, así que la paginación, el scroll y los filtros sobreviven a la navegación.

### Estructura del proyecto

```
lib/
├── main.dart / bootstrap.dart      arranque, handlers globales de errores, carga del tema
├── app/                            MaterialApp.router, rutas, scroll behavior
├── core/
│   ├── config/                     AppConfig (dart-define con defaults)
│   ├── di/                         get_it + injectable
│   ├── error/                      AppException (data) · Failure (domain/UI) · Result<T>
│   ├── network/                    Dio, conversión de errores y ConnectivityService
│   ├── database/                   Drift: tablas y migraciones
│   ├── observability/              ErrorReporter, BlocObserver
│   └── ui/                         tema, breakpoints, paleta desde imagen, widgets compartidos
├── features/
│   ├── pokemon/
│   │   ├── domain/                 entidades, filtros, repositorios (interfaces), casos de uso
│   │   ├── data/                   DTOs, mappers, datasources remoto/local, repositorios, CachedResource
│   │   └── presentation/           cubits + states, páginas, widgets
│   └── settings/                   preferencia de tema (domain · data · presentation)
└── l10n/                           ARB en / es
test/                               espejo de lib/ + helpers y fakes
docs/                               specs, plan por fases, reglas de código, capturas
```

---

## 💾 Offline y caché en detalle

El esquema de Drift (versión 3) separa **caché regenerable** de **datos del usuario**:

```mermaid
erDiagram
    pokemon_summaries {
        int id PK
        text name
        text image_url
        int position
        datetime cached_at
    }
    pokemon_details {
        int id PK
        text name
        text image_url
        int height
        int weight
        text types_json
        text stats_json
        text abilities_json
        datetime cached_at
    }
    cache_meta {
        text key PK
        text value
    }
    json_cache {
        text key PK
        text json
        datetime cached_at
    }
    favorites {
        int id PK
        text name
        text image_url
        datetime added_at
    }
    settings {
        text key PK
        text value
    }
```

> Las tres primeras tablas y `json_cache` son caché y se pueden regenerar. `favorites` y `settings` son datos del usuario, por eso las migraciones son **aditivas** (`onUpgrade` solo crea tablas nuevas).

Política de lectura de un recurso con TTL (detalle, especie, evoluciones y tipos):

```mermaid
flowchart TD
    A[Pedido de recurso] --> B{¿Caché fresco<br/>menor a 24 h?}
    B -- sí --> Z[Devolver caché]
    B -- no --> C[Pedir a la red]
    C -- OK --> D[Guardar sin bloquear] --> Y[Devolver dato fresco]
    C -- 404 --> E[Failure NotFound<br/>nunca se tapa con caché]
    C -- sin red --> F{¿Hay dato viejo?}
    F -- sí --> G[Devolver viejo<br/>marcado isFromCache]
    F -- no --> H[Failure real con reintento]
```

Detalles que evitan bugs clásicos:

- **Páginas por `position`**: offline se lee exactamente la ventana pedida, sin duplicar ítems al paginar.
- **Escrituras `unawaited`** y **lecturas con timeout de 3 s**: una base trabada nunca congela la UI.
- **Entrada corrupta = miss**: se vuelve a pedir en lugar de romper.
- **El remoto siempre gana**: upsert por id con `cached_at` actualizado.

---

## 🎨 UI, responsive y tema

| Breakpoint   | Ancho      | Layout                                                                          |
| ------------ | ---------- | ------------------------------------------------------------------------------- |
| **Compact**  | < 600      | Grid de 2 columnas; el detalle es una pantalla aparte                           |
| **Medium**   | 600 – 1024 | Más columnas (`maxCrossAxisExtent`), landscape se adapta solo                   |
| **Expanded** | ≥ 1024     | **Master-detail**: lista a la izquierda, detalle a la derecha, URL sincronizada |

- El layout se decide con `LayoutBuilder` (ancho disponible), no con la plataforma. Una sola `PokedexPage` sirve `/` y `/pokemon/:id`.
- En el detalle, el panel hero pasa a scroll en pantallas bajas para evitar overflow en landscape.
- **Tema**: `ColorScheme.fromSeed` claro/oscuro, tipografía Poppins y colores por tipo en `core/ui/theme`. Las cards usan `ColorScheme.fromImageProvider` sobre el arte (memoizado por URL y brillo).
- Animaciones: fade y desplazamiento de entrada en cada card, hover en desktop, skeletons animados propios.
- Sin colores, spacing ni textos sueltos en los widgets: tokens de tema y ARB.

---

## 🧰 Stack y decisiones

| Necesidad    | Elección                        | Por qué                                                                               |
| ------------ | ------------------------------- | ------------------------------------------------------------------------------------- |
| Estado       | `flutter_bloc` (Cubit)          | Pedido por la prueba; el Cubit cumple el rol de ViewModel sin la ceremonia de eventos |
| Persistencia | `drift` + `drift_flutter`       | SQL tipado, rangos por posición y wasm en web con la misma API                        |
| HTTP         | `dio`                           | Timeouts, interceptors y adapter reemplazable en tests                                |
| Red          | `connectivity_plus`             | Aviso de que volvió la conexión para recargar solo                                    |
| DI           | `get_it` + `injectable`         | Inyección contra interfaces sin boilerplate manual                                    |
| Modelos      | `freezed` + `json_serializable` | Estados y DTOs inmutables, uniones exhaustivas                                        |
| Navegación   | `go_router`                     | URLs profundas en web                                                                 |
| Imágenes     | `cached_network_image`          | Caché en disco en mobile y placeholder/fallback                                       |
| Lint         | `very_good_analysis`            | Reglas estrictas y consistentes                                                       |
| Tests        | `flutter_test` + `mocktail`     | Mocks sin codegen                                                                     |
| i18n         | `gen-l10n` (ARB en/es)          | Sin strings hardcodeadas                                                              |

### Decisiones clave

| Decisión                                                       | Alternativa descartada                                | Motivo                                                                                                                          |
| -------------------------------------------------------------- | ----------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| Búsqueda sobre lo ya descargado, con debounce de 500 ms        | Descargar el catálogo completo o buscar contra la API | PokéAPI no tiene búsqueda; así no hay requests extra, es instantánea y funciona offline. A cambio, solo encuentra lo ya cargado |
| El resultado del request manda; `connectivity_plus` solo avisa | Decidir el estado offline con el plugin               | El plugin dice que hay red, no que la API responde; se usa solo para recuperarse al volver la conexión                          |
| Master-detail por ancho en una sola página                     | Router con shells anidados                            | Menos acoplamiento y el mismo árbol para todos los tamaños                                                                      |
| `PokemonSummary` y `PokemonDetail` separados                   | Una entidad con campos nulos                          | Evita `!` y estados imposibles                                                                                                  |
| Favoritos y tipo como filtros excluyentes                      | Combinarlos                                           | Un único criterio visible a la vez, más fácil de entender                                                                       |

---

## 🌐 Endpoints de PokéAPI

| Endpoint                     | Uso                                                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------------------------------------- |
| `GET /pokemon?limit&offset`  | Páginas del listado                                                                                             |
| `GET /pokemon/{id}/`         | Detalle: tipos, stats, habilidades, medidas                                                                     |
| `GET /pokemon-species/{id}/` | Descripción, categoría, hábitat y referencia a la cadena evolutiva                                              |
| `GET /evolution-chain/{id}/` | Cadena evolutiva y condiciones                                                                                  |
| `GET /type/{name}/`          | Ids de cada tipo para el filtro, que se cruzan con lo ya descargado (un request chico por tipo, la primera vez) |

La lista no trae imágenes: se arma la URL del arte oficial desde el `id`, sin requests extra.

---

## ✅ Calidad, tests y CI

- **192 tests** (`flutter test`) con `mocktail`; el análisis estático (`flutter analyze`) corre sin issues.
- Hay tests de regresión para cada bug de layout corregido (overflow en landscape, barra de búsqueda a ancho completo, vistas de error/vacío con scroll).
- Un `flutter_test_config.dart` global anula la extracción de paleta de imágenes para que los tests sean determinísticos.
- Detalle de qué se testea y por qué en la [pregunta 7](#7-testing).

```bash
make analyze && make test
```

**CI** (`.github/workflows/ci.yml`): formato → análisis → tests con cobertura → build web.

**Git**: Conventional Commits, un commit por unidad revisable, trabajo en `feature/pokedex`.

---

## 🤖 Cómo usé IA en esta prueba

No usé la IA como un chat suelto que devuelve código para copiar. La traté como un agente de desarrollo (Claude Code) trabajando dentro del repo, con un contexto escrito, un plan por fases y una persona que decide y revisa. El código lo escribió el agente; las decisiones, la revisión y las pruebas en dispositivos fueron mías.

```mermaid
flowchart LR
    A["1 · Especificación<br/>docs/specs.md"] --> B["2 · Plan por fases<br/>docs/plan.md con checkboxes"]
    B --> C["3 · Reglas para el agente<br/>CLAUDE.md + docs/golden-rules.md"]
    C --> D["4 · Implementación por fase<br/>código + tests + commit"]
    D --> E["5 · Verificación<br/>analyze · tests · builds · emulador"]
    E --> F["6 · Revisión humana<br/>capturas, bugs, decisiones"]
    F -.corrige.-> D
```

### Qué hice yo y qué hizo el agente

| Etapa                      | Qué se hizo                                                                                                                                                                                                                        |
| -------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Contexto**               | Escribí (con el agente) el plan y las reglas antes de programar: arquitectura, convenciones, idioma de código y commits, y qué no hacer. Así el agente parte de las mismas convenciones que tendría una persona nueva en el equipo |
| **Implementación**         | El agente implementó fase por fase, con tests en la misma entrega que el código y checkboxes del plan marcados al cerrar cada fase                                                                                                 |
| **Verificación**           | Cada cambio pasó por `flutter analyze`, los tests y los builds de web, Android e iOS, y por pruebas en emulador. No se dio por terminado nada solo porque «compilaba»                                                              |
| **Decisiones de producto** | Las tomé yo mirando la app corriendo: filtros de tipo y favoritos excluyentes, búsqueda solo sobre lo ya descargado con debounce, selector de tema, scroll infinito sin botón «Cargar más»                                         |
| **Detección de bugs**      | La encontré yo con capturas y logs: botón de volver flotando, imágenes que se movían al cargar, overflow en landscape, barra de búsqueda corta en pantallas anchas. Cada uno quedó con un test de regresión                        |

### Reglas que le di al agente

- Seguir `docs/golden-rules.md` y la arquitectura del plan; nada de lógica en los widgets ni valores de UI sueltos.
- Código, comentarios y commits en inglés; README en español.
- Comentarios solo cuando el código no puede explicar el porqué, en una línea.
- No hacer commit ni push sin que yo lo pida.
- Actualizar el plan al cerrar cada fase.

### Dónde la IA se equivocó y cómo se corrigió

Dejar esto por escrito es parte del método: la IA acelera, pero hay que auditarla.

- **Documentación que exageraba.** El README prometía un botón «Cargar más» en desktop que en la práctica no se llegaba a ver, porque el scroll infinito precarga antes. Lo detecté al probar y terminamos quitando el botón. Más tarde, una revisión del README contra el código encontró el diagrama de la base con columnas incorrectas y una nota sobre tipos que daba por guardado un dato que no se guardaba.
- **Una solución que creó otro bug.** Un arreglo para que el detalle ocupara toda la pantalla estiró el botón de volver. Se rediseñó como una barra superior dentro del hero.
- **Una búsqueda que descargaba de más.** La primera versión pedía el catálogo completo de ~1.000 Pokémon al primer uso. Lo cuestioné y la cambiamos para que filtre lo ya descargado, sin requests extra.

### Qué me llevo

- El agente rinde en proporción al contexto que se le da: reglas explícitas, un plan verificable y tests que digan si algo se rompió.
- Revisar lo escrito importa tanto como revisar el código: la documentación también se desactualiza y también hay que probarla.
- Delegar la escritura no es delegar el criterio. Las decisiones de arquitectura y de producto siguen siendo de quien firma el trabajo.

---

## Preguntas

### 1. Arquitectura y escalabilidad

**Feature-first + Clean Architecture + MVVM**, con el Cubit como ViewModel:

`Page/Widget → Cubit → UseCase → Repository (interfaz) → RepositoryImpl → RemoteDataSource | LocalDataSource`

- `domain` es Dart puro (sin Flutter, Dio ni Drift): entidades, interfaz del repositorio y casos de uso.
- `data` implementa esa interfaz y es el único lugar que conoce Dio y Drift.
- `presentation` solo conoce casos de uso y estados.
- Las dependencias van siempre hacia abajo y se inyectan con `get_it`/`injectable` contra interfaces.

Para escalar a un producto real, una feature nueva es una carpeta nueva con las mismas tres capas, sin tocar `core`. Cambiar Drift o Dio, o agregar un tercer origen de datos, afecta solo a `data`. Para Web no hay `dart:io` fuera de la conexión de base de datos, que se resuelve con `drift_flutter` (nativo o wasm según plataforma).

### 2. Trade-offs por el timebox de 1 día

- **Drift en lugar de una caja clave-valor.** Tiene más setup (esquema, codegen, wasm en web) pero permite reconstruir páginas por rango de posición, que es justo lo que necesita la paginación offline. Es la decisión más cara del proyecto.
- **La conectividad es una pista, no la verdad.** El estado offline se infiere del resultado de cada request (es lo único que dice si la API responde). `connectivity_plus` se usa solo para reaccionar al volver la red, y el listado repite únicamente lo que falló: la carga inicial, la página que no llegó (sin perder las ya cargadas) o la actualización. Si quedó una actualización fallida o solo se mostraban datos guardados, vuelve a pedir las páginas ya cargadas y reemplaza ese rango en el lugar, sin cambiar el contenido ni la posición del scroll; si alguna página falla o vuelve de caché, no cambia nada. Si el catálogo terminó antes de lo esperado, descarta lo que sobraba.
- **La búsqueda es local y solo cubre lo ya descargado**: PokéAPI no tiene endpoint de búsqueda y traer los ~1.000 Pokémon solo para buscar es un costo que no se justifica, así que se filtran los resúmenes que ya están en SQLite (los de las páginas que el usuario fue cargando). Es instantánea y offline y no hace ningún request; el costo es que no encuentra un Pokémon que todavía no se cargó. La pantalla de «sin resultados» lo explica y el usuario puede seguir scrolleando el listado. Se aplica un _debounce_ de 500 ms para no filtrar en cada tecla.
- **Los filtros por tipo piden `/type/{name}` la primera vez**: hasta que se usó cada tipo online no se puede filtrar por él sin conexión.
- **Cubits probados con `mocktail` y expectativas sobre el stream** en lugar de agregar `bloc_test`: alcanza para lo que se verifica y evita una dependencia más.
- **Master-detail por URL** en lugar de un router con shells anidados: una sola página sirve `/` y `/pokemon/:id` y decide el layout por ancho.
- Imágenes: se arma la URL del arte oficial desde el id; no se verifica que exista antes de pedirla (hay placeholder y fallback de error).

### 3. Gestión de estado y side-effects

Flujo: la UI observa un `State` inmutable (`freezed`) del Cubit; las acciones del usuario llaman métodos del Cubit; el Cubit llama a un caso de uso y emite estados.

- Los widgets no tienen lógica: reciben callbacks que delegan al Cubit.
- El Cubit solo ve `Result<T>` con un `Failure` tipado; nunca excepciones ni Dio/Drift.
- **Los side-effects están aislados en `data`.** Los datasources lanzan solo `AppException`; el repositorio es el único con `try/catch`, mapea a `Failure`, reporta con `ErrorReporter` y decide la política de caché.
- El Cubit evita requests duplicados, deriva el `offset` de los ítems cargados, conserva la lista si falla una página posterior y no emite si ya fue cerrado.
- El Cubit de la lista vive por encima del router: la paginación y el scroll sobreviven a la navegación.

El acoplamiento se evita con interfaces inyectadas en cada frontera (repositorio, datasources, reporter), lo que permite testear cada capa con la inmediata inferior simulada.

### 4. Offline y caché

**Qué se guarda** (Drift/SQLite, funciona en mobile y web):

| Tabla               | Contenido                                                                             |
| ------------------- | ------------------------------------------------------------------------------------- |
| `pokemon_summaries` | id, nombre, imagen, `position` (offset global), `cached_at`                           |
| `pokemon_details`   | detalle completo, `cached_at`                                                         |
| `cache_meta`        | `total_count`                                                                         |
| `json_cache`        | Recursos que se leen enteros: especie con su cadena evolutiva y miembros de cada tipo |
| `favorites`         | Favoritos del usuario (dato propio, no caché)                                         |
| `settings`          | Preferencias del usuario (tema)                                                       |

**Política**

- **Páginas: network-first con escritura al caché.** Si el remoto responde, se devuelve y se persiste sin bloquear la UI. Si falla, se lee la misma ventana por `position`, de modo que cada página offline es exactamente la que correspondía y no se duplican ítems. Si no hay nada guardado, se muestra el error real (no una lista vacía).
- **Detalle: cache-first mientras está fresco (< 24 h)**, si no network-first y, si la red falla, se muestra el dato viejo marcado como offline.
- **Especie, evoluciones y tipos** comparten una misma política (`CachedResource`): caché fresco < 24 h, si no red y, si falla, dato viejo marcado como offline. Una entrada corrupta cuenta como miss.
- Un 404 nunca se tapa con caché.

**Conflictos dato cacheado vs remoto:** el remoto siempre gana (upsert por id y `cached_at` actualizado); el caché solo se usa cuando el remoto no está disponible.

**Versionado e invalidación:** `schemaVersion` con `MigrationStrategy` (las migraciones son aditivas: los favoritos son datos del usuario y no se pueden regenerar, a diferencia del caché), TTL por `cached_at` y `clearCache()`. Las lecturas de caché tienen timeout para que una base trabada nunca congele la UI.

### 5. Flutter Web

**Decisiones**

- Responsive por **ancho disponible** (`LayoutBuilder`), no por plataforma: compact < 600, medium 600–1024, expanded ≥ 1024.
  - Compact: grid de 2 columnas y detalle a pantalla completa.
  - Medium: más columnas (el grid usa `maxCrossAxisExtent`), así landscape se adapta solo.
  - Expanded: **master-detail** (lista a la izquierda, detalle a la derecha).
- Landscape: el detalle pasa a imagen al costado de los datos cuando hay ancho.
- Navegación con **URLs reales** (`usePathUrlStrategy`), deep link a `/pokemon/25`, botón atrás del navegador/sistema que vuelve al listado.
- Interacción tipo desktop: cursor y hover en cards (`InkWell`), foco y teclado, arrastre con mouse/trackpad (`ScrollBehavior`), scroll infinito con precarga de la página siguiente, ancho máximo del contenido del detalle.
- Performance: miniaturas decodificadas a tamaño chico (`memCacheWidth`), `SliverGrid.builder`, skeletons en vez de spinners.

**Limitaciones y mitigación**

- **Drift en web** necesita `sqlite3.wasm` y `drift_worker.js` versionados con las dependencias; sin cross-origin isolation usa IndexedDB (más lento que OPFS). Mitigación: documentado, y las lecturas de caché tienen timeout.
- **Imágenes offline en web** dependen de la caché HTTP del navegador, no de disco propio. Mitigación futura: service worker con precache de sprites.
- **CORS:** PokéAPI y el CDN de sprites responden `Access-Control-Allow-Origin: *`; si se cambia `SPRITE_BASE_URL` hay que verificarlo.
- **Bundle y primer render** pesados (CanvasKit); mitigación: probar el renderer WebAssembly (`--wasm`) y carga diferida.
- **SEO/compartir:** es una SPA; para indexar haría falta prerender/SSR.

### 6. Calidad: tres decisiones de código limpio

1. **Errores tipados en vez de `catch (_)`.** `AppException` (solo `data`) → `Failure` (domain/UI) → `Result<T>`. La UI mapea con un `switch` exhaustivo ([`error_view.dart`](lib/core/ui/widgets/error_view.dart)); si se agrega un `Failure` nuevo el compilador marca los lugares a cubrir.
2. **Estado inmutable y modelado explícito.** `PokemonListState` (`freezed`) separa `failure` (no hay nada que mostrar) de `loadMoreFailure` (hay lista y falló la siguiente página), así no se pierde contenido ante un error parcial ([`pokemon_list_state.dart`](lib/features/pokemon/presentation/cubit/pokemon_list_state.dart)).
3. **Cero valores de UI sueltos.** Colores, tipografía, spacing y radios viven en `core/ui/theme` (con `ThemeExtension` para lo que no entra en `ColorScheme`) y los textos en ARB; los widgets usan tokens ([`app_theme.dart`](lib/core/ui/theme/app_theme.dart)).

Además: `AppConfig` con defaults para que `flutter run` funcione sin parámetros ([`app_config.dart`](lib/core/config/app_config.dart)) y `very_good_analysis` como lint.

### 7. Testing

**192 tests** sobre código no generado.

| Qué                     | Por qué                                                                                                                                                                                                                                  |
| ----------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `PokemonRepositoryImpl` | Es donde vive la política de caché: remoto OK, fallback por ventana, sin datos, 404, TTL, remoto gana, fallo de escritura/lectura de caché                                                                                               |
| Cubits                  | Paginación, no duplicar requests, error en `loadMore` conserva ítems, refresh, retry, errores de actualización y de paginación separados, recuperación al volver la conexión (sin perder páginas ni duplicar requests), cierre del cubit |
| Datasources             | DAO Drift en memoria (rango por posición, upsert, clear) y Dio con adapter falso (params, 404/500, payload inválido)                                                                                                                     |
| DTOs y mappers          | Round-trip JSON, extracción de id desde la URL, fallbacks de imagen; también verificados contra respuestas reales de la API                                                                                                              |
| Búsqueda y favoritos    | Filtro puro por nombre/número/tipo, `PokemonSearchCubit` (debounce, ráfagas de teclas con una sola búsqueda, solo lo descargado, tipo cacheado, favoritos sin red, fallo y reintento), favoritos en Drift                                |
| Especie y evoluciones   | Mappers contra payloads reales, política de caché compartida, cadena que falla sin romper el texto, layouts lineal y en abanico                                                                                                          |
| Widgets                 | loading/error/empty/success, banner offline, layouts a 360 / 740×360 / 820 / 1440 px sin overflow, master-detail, deep links, id inválido, botón atrás, redimensionar de desktop a phone                                                 |

**Qué agregaría primero**, en orden:

1. Integration test del flujo offline completo con base real y red cortada.
2. Golden tests de card y detalle (light/dark) para detectar regresiones visuales.
3. Test de migración de esquema de Drift al subir `schemaVersion`.

### 8. Git

- **Conventional Commits** (`feat(scope):`, `test:`, `chore:`, `docs:`), en inglés y en imperativo.
- **Un commit por unidad revisable**, siguiendo las capas: bootstrap → core → dominio y datos → cubits → UI → tests → docs. Cada commit compila y deja los tests en verde.
- Los tests van en el mismo commit que el código que cubren en las capas de datos y cubits.
- El cuerpo del commit explica el _por qué_ de decisiones no obvias (política de caché, rutas hermanas).
- Trabajo en la rama `feature/pokedex`; la CI (`.github/workflows/ci.yml`) corre formato, análisis, tests y build web.

### 9. Pendientes (priorizados)

Primero lo que da más confianza en lo que ya existe y después las funciones nuevas.

1. **Probar el flujo offline completo con persistencia real.** Hoy la caché se prueba con una base en memoria. Cómo: un integration test que cargue varias páginas con una base en disco, cierre la app, corte la red y verifique que listado, detalle y favoritos sigan disponibles al reabrir.
2. **Imágenes offline en web con caché limitada y versionada.** Hoy dependen de la caché HTTP del navegador y no hay garantía de que sigan disponibles. Cómo: un service worker que precachee el arte de lo ya visto con un tope de tamaño y un número de versión para invalidarlo.
3. **Medir lo que hoy solo se loguea.** Cómo: reemplazar `ErrorReporter` por Crashlytics o Sentry y agregar métricas de latencia y de errores de persistencia. En los repositorios, registrar cuándo se reutiliza un dato vigente, cuándo falta o venció y cuándo se recurre a datos guardados porque falló el remoto; `isFromCache` por sí solo no alcanza, porque un detalle vigente leído de caché sale como no cacheado.
4. **Búsqueda sobre todos los Pokémon.** Hoy solo cubre los ya cargados. Cómo: un índice local liviano con nombre e id (~12 KB con gzip), descargado una vez en segundo plano y guardado en `json_cache` con el mismo TTL que el resto.
5. **Matchups de tipos.** Cómo: ampliar el mapper de `/type/{name}` para guardar `damage_relations`, hoy solo se guardan los ids, y mostrar fortalezas y debilidades en el detalle.
