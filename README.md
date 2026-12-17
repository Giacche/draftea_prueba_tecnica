# Pokédex — Flutter (iOS · Android · Web)

Pokédex sobre [PokéAPI](https://pokeapi.co/) con listado paginado, detalle, soporte offline, estado con **Cubit**, layouts responsive (mobile / tablet / desktop), landscape y Flutter Web.

- Listado con scroll infinito, skeletons y estados loading / error / empty.
- Detalle (arte oficial, tipos, altura, peso, habilidades, stats base) con descripción de la Pokédex, categoría, rareza y **cadena evolutiva** navegable.
- **Búsqueda** por nombre o número y **filtros** por tipo y favoritos, todo local y disponible offline.
- **Favoritos** guardados en SQLite.
- Cards teñidas con los colores del arte de cada Pokémon y detalle coloreado por tipo.
- Offline: lo ya visto se guarda en SQLite (Drift) y se muestra sin conexión con un aviso.
- URLs reales en web: `/` y `/pokemon/25` (deep link).
- Español e inglés (`gen-l10n`) y tema claro/oscuro/sistema con selector en la barra superior, guardado en SQLite.

## Cómo correr

Requisitos: Flutter `3.50.3` (Dart `3.14.3`); el repo trae `.fvmrc` para quien use [fvm](https://fvm.app). No hace falta ninguna variable de entorno.

```bash
flutter pub get

# mobile (simulador/emulador o dispositivo)
flutter run

# web
flutter run -d chrome
flutter build web --release
```

El código generado (`*.g.dart`, `*.freezed.dart`, `injection.config.dart`, l10n) está versionado, así que se puede correr directo. Para regenerarlo:

```bash
make gen        # build_runner + gen-l10n
make analyze    # flutter analyze
make test       # flutter test --coverage
```

Configuración opcional por `--dart-define`: `API_BASE_URL`, `SPRITE_BASE_URL`, `CONNECT_TIMEOUT`, `RECEIVE_TIMEOUT` (todas con valor por defecto).

### Web: assets de la base de datos

Drift en web usa `web/sqlite3.wasm` y `web/drift_worker.js`, versionados junto al lockfile (`sqlite3 3.9.3`, `drift 2.36.0`). Si se actualizan esos paquetes hay que bajar los assets de la misma versión desde sus releases.

## Estructura

```
lib/
  app/                 MaterialApp.router, rutas, scroll behavior
  core/
    config/            AppConfig (dart-define con defaults)
    di/                get_it + injectable
    error/             AppException (data) · Failure (domain/UI) · Result<T>
    network/           Dio + conversión de errores
    database/          Drift (tablas y migraciones)
    observability/     ErrorReporter, BlocObserver
    ui/                tema (colores, tipografía, spacing, radios), breakpoints, widgets compartidos
  features/pokemon/
    domain/            entidades, repositorio (interfaz), casos de uso
    data/              DTOs, mappers, datasources remoto/local, repositorio
    presentation/      cubits + states, páginas, widgets
  l10n/                ARB en/es
test/                  espejo de lib/ + helpers
```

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
- **Sin dependencia de conectividad.** El estado offline se infiere del resultado del request, no de un plugin de red: es lo único que dice si la API realmente responde.
- **La búsqueda es local**: PokéAPI no tiene endpoint de búsqueda, así que se descarga una vez el catálogo (id y nombre, ~1.000 Pokémon) y se filtra en memoria. Es instantáneo y funciona offline, a costa de una descarga inicial de ~90 KB.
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

| Tabla | Contenido |
|---|---|
| `pokemon_summaries` | id, nombre, imagen, `position` (offset global), `cached_at` |
| `pokemon_details` | detalle completo, `cached_at` |
| `cache_meta` | `total_count` |
| `json_cache` | Recursos que se leen enteros: especie con su cadena evolutiva, catálogo para la búsqueda y miembros de cada tipo |
| `favorites` | Favoritos del usuario (dato propio, no caché) |
| `settings` | Preferencias del usuario (tema) |

**Política**
- **Páginas: network-first con escritura al caché.** Si el remoto responde, se devuelve y se persiste sin bloquear la UI. Si falla, se lee la misma ventana por `position`, de modo que cada página offline es exactamente la que correspondía y no se duplican ítems. Si no hay nada guardado, se muestra el error real (no una lista vacía).
- **Detalle: cache-first mientras está fresco (< 24 h)**, si no network-first y, si la red falla, se muestra el dato viejo marcado como offline.
- **Especie, evoluciones, catálogo y tipos** comparten una misma política (`CachedResource`): caché fresco < 24 h, si no red y, si falla, dato viejo marcado como offline. Una entrada corrupta cuenta como miss.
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
- Interacción tipo desktop: cursor y hover en cards (`InkWell`), foco y teclado, arrastre con mouse/trackpad (`ScrollBehavior`), botón «Cargar más» visible además del scroll infinito, ancho máximo del contenido del detalle.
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

**163 tests** sobre código no generado.

| Qué | Por qué |
|---|---|
| `PokemonRepositoryImpl` | Es donde vive la política de caché: remoto OK, fallback por ventana, sin datos, 404, TTL, remoto gana, fallo de escritura/lectura de caché |
| Cubits | Paginación, no duplicar requests, error en `loadMore` conserva ítems, refresh, retry, cierre del cubit |
| Datasources | DAO Drift en memoria (rango por posición, upsert, clear) y Dio con adapter falso (params, 404/500, payload inválido) |
| DTOs y mappers | Round-trip JSON, extracción de id desde la URL, fallbacks de imagen; también verificados contra respuestas reales de la API |
| Búsqueda y favoritos | Filtro puro por nombre/número/tipo, `PokemonSearchCubit` (catálogo una sola vez, tipo cacheado, favoritos sin red, fallo y reintento), favoritos en Drift |
| Especie y evoluciones | Mappers contra payloads reales, política de caché compartida, cadena que falla sin romper el texto, layouts lineal y en abanico |
| Widgets | loading/error/empty/success, banner offline, layouts a 360 / 740×360 / 820 / 1440 px sin overflow, master-detail, deep links, id inválido, botón atrás, redimensionar de desktop a phone |

**Qué agregaría primero**, en orden:
1. Integration test del flujo offline completo con base real y red cortada.
2. Golden tests de card y detalle (light/dark) para detectar regresiones visuales.
3. Test de migración de esquema de Drift al subir `schemaVersion`.

### 8. Git

- **Conventional Commits** (`feat(scope):`, `test:`, `chore:`, `docs:`), en inglés y en imperativo.
- **Un commit por unidad revisable**, siguiendo las capas: bootstrap → core → dominio y datos → cubits → UI → tests → docs. Cada commit compila y deja los tests en verde.
- Los tests van en el mismo commit que el código que cubren en las capas de datos y cubits.
- El cuerpo del commit explica el *por qué* de decisiones no obvias (política de caché, rutas hermanas).
- Trabajo en la rama `feature/pokedex`; la CI (`.github/workflows/ci.yml`) corre formato, análisis, tests y build web.

### 9. Pendientes (priorizados)

1. **Estadísticas comparativas y matchups de tipos** (fortalezas/debilidades) desde `/type/{name}`, que ya está cacheado.
2. **Tests de integración y golden** del flujo offline con base real y red cortada.
3. **Precache de imágenes offline en web** con service worker y límite de caché (hoy el TTL solo cubre datos).
4. **Persistir el último filtro usado** (hoy solo el tema se guarda).
5. **Observabilidad real**: reemplazar `ErrorReporter` por Crashlytics/Sentry y agregar métricas de cache hit/miss.
