# Plan de implementación — Pokédex (Flutter mobile + web)

Prueba técnica: Pokédex sobre PokéAPI con listado paginado, detalle, soporte offline, **Cubit**, responsive + landscape, iOS/Android/Web y README con las 9 preguntas obligatorias (ver [specs.md](./specs.md)). Timebox: 1 día. Prima un alcance chico bien resuelto.

Estado: todas las fases implementadas (ver README para el resultado final).

## 1. Decisiones

| Tema | Decisión |
|---|---|
| Estado | `flutter_bloc` Cubit como ViewModel (MVVM) |
| Arquitectura | Feature-first + Clean Architecture (presentation → domain ← data) |
| Persistencia | Drift (SQLite; web vía wasm con `drift_flutter`) |
| DI / codegen | `get_it` + `injectable` + `freezed` + `json_serializable` |
| HTTP | `dio` |
| Navegación | `go_router` (`/`, `/pokemon/:id`; URLs profundas en web) |
| Idioma | Código y commits en inglés, README en español; l10n `en`/`es` con `gen-l10n` |
| Lints | `very_good_analysis` |
| Testing | Híbrido: repository + cubits (`mocktail` + expectativas sobre el stream) + widget tests de estados/responsive |

Otras dependencias: `cached_network_image`, `connectivity_plus` (solo recuperación al volver la red; la verdad es el resultado del request), `equatable`. Dev: `mocktail`, `build_runner`, `drift_dev`, `injectable_generator`.

## 2. Principios de diseño

- Flujo por capas, dependencias solo hacia abajo: `Page/Widget → Cubit → UseCase → Repository (abstract) → RepositoryImpl → RemoteDS | LocalDS`.
- `domain` en Dart puro (sin Flutter, Dio ni Drift).
- Estado inmutable (`freezed`), sin `setState` (salvo controllers con `dispose`), sin lógica en widgets.
- Siempre loading / error / empty, con skeleton en pantallas que cargan datos.
- Cero strings, colores o spacing hardcodeados: l10n + tokens de tema.
- Errores tipados y reportados; nunca `catch (_)` mudo.

## 3. Pitfalls a evitar

- Fallback offline que devuelve toda la lista cacheada sin respetar `offset` (duplica ítems al paginar) → cache por `position`.
- Cubit creado dentro de `build()` de la página y botón atrás con `go('/')`: se pierden páginas y scroll → el cubit de lista vive sobre el router; atrás con `pop` y `go('/')` solo si no hay stack (deep link web).
- Entidad única con campos nulos (`types!`) → `PokemonSummary` y `PokemonDetail` separadas.
- Config que exige `--dart-define` para correr → defaults en `AppConfig`.
- Valores de UI sueltos (`Color(0x..)`, `EdgeInsets`) → tokens y `Theme.of(context)`.
- Layout "desktop" que solo centra una lista → grid + master-detail.
- Cache sin versión ni TTL.

## 4. Arquitectura

```
lib/
  main.dart / bootstrap.dart
  app/            app.dart, router.dart
  core/
    config/       app_config.dart (dart-define con defaults)
    di/           injection.dart (+ .config.dart)
    network/      dio_client.dart
    error/        exceptions.dart (sealed AppException, solo data),
                  failures.dart (sealed Failure), result.dart (sealed Result<T>)
    database/     app_database.dart (Drift) + conexión native/web
    observability/ app_bloc_observer.dart, error_reporter.dart
    ui/
      theme/      app_colors.dart (+ ThemeExtension colores por tipo), app_typography.dart,
                  app_spacing.dart, app_radius.dart, app_theme.dart (light/dark)
      breakpoints.dart, responsive_builder.dart
      widgets/    error_view, empty_view, loading, offline_banner
  features/pokemon/
    domain/       entities (PokemonSummary, PokemonDetail), pokemon_repository.dart,
                  usecases (GetPokemonPage, GetPokemonDetail)
    data/         datasources (remote Dio, local Drift DAO), dtos (freezed + json),
                  mappers, repositories/pokemon_repository_impl.dart
    presentation/ cubit (list, detail + states), pages, widgets
test/             espejo de lib/ + helpers/
```

### Estado (Cubit)
- `PokemonListState`: `status {initial, loading, success, failure}`, `items`, `hasMore`, `isLoadingMore`, `loadMoreFailure?`, `failure?`, `isFromCache`. Un único estado con `copyWith` (fallar `loadMore` no pierde la lista).
- `PokemonDetailState`: `loading | success(detail, isFromCache) | failure(Failure)`.
- Guardas contra requests duplicados, `refresh()`, `retry()`, chequeo `isClosed` antes de `emit`.

### Errores
1. **Excepciones (solo data)**: `sealed AppException` → `NetworkException`, `ServerException(statusCode)`, `NotFoundException`, `CacheException`, `ParsingException`. Datasources lanzan solo estas; `DioException` se convierte ahí.
2. **Failures (domain/presentation)**: `sealed Failure` → `NetworkFailure`, `ServerFailure`, `NotFoundFailure`, `CacheFailure`, `UnknownFailure`.

`RepositoryImpl` es el único con `try/catch`: mapea `AppException` → `Failure`, aplica la política de caché y devuelve `Result<T>`. Catch genérico final → `UnknownFailure` reportando error + stacktrace. La UI mapea `Failure` con `switch` exhaustivo.

### Observabilidad
`AppBlocObserver`, `ErrorReporter` abstracto (impl con `dart:developer`; el repository reporta `'Pokemon - List'`, `'Pokemon - Detail'`), `FlutterError.onError` y `PlatformDispatcher.instance.onError` en `bootstrap()`.

## 5. Contenido
- **Lista**: `PokemonSummary(id, name, imageUrl)`, páginas de 20, `hasMore` por `next`/`count`, nombre capitalizado y `#025`.
- **Detalle**: official-artwork (fallback `front_default`), tipos (chips con color por tipo), altura/peso (dm→m, hg→kg), stats base (barras), habilidades.
- **Imágenes**: el listado no trae sprites; se extrae el `id` de la `url` del recurso y se arma la URL de `PokeAPI/sprites` (0 requests extra a la API). `cached_network_image` con `memCacheWidth`, placeholder y error widget. Offline: caché de disco en mobile, caché HTTP del navegador en web.

## 6. Offline / caché (Drift)

Tablas:
- `pokemon_summaries(id PK, name, image_url, position, cached_at)` — `position` = offset + índice global.
- `pokemon_details(id PK, name, height, weight, types json, stats json, abilities json, image_url, cached_at)`.
- `cache_meta(key PK, value)` — `total_count`, etc.

Política (network-first, write-through):
1. Pedir al remoto → upsert transaccional → devolver datos frescos.
2. Si falla por red/timeout → leer de Drift por rango `position`. Sin datos → `Failure` real (no lista vacía silenciosa). `isFromCache = true` → banner.
3. Detalle: cache-first mientras está fresco (< 24 h); si no, network-first con fallback al dato viejo marcado como offline. La escritura al caché no bloquea la respuesta y las lecturas tienen timeout (3 s).
- **Conflictos**: el remoto siempre gana (upsert por PK).
- **Versionado/invalidación**: `schemaVersion` + `MigrationStrategy`, TTL por `cached_at`, `clearCache()`.
- **Riesgo web**: setup de Drift con wasm (`sqlite3.wasm`, `drift_worker.js`). Se valida en Fase 1; fallback IndexedDB; último recurso otra persistencia.

## 7. UI / Responsive / Web
- Breakpoints: compact < 600, medium 600–1024, expanded ≥ 1024, vía `LayoutBuilder`.
- Compact: grid 2 col; medium: 3–4 col; expanded: master-detail con URL sincronizada. `SliverGridDelegateWithMaxCrossAxisExtent` para que landscape se adapte.
- Landscape: detalle en `Row` (imagen | datos), sin overflow.
- Paginación: scroll infinito (umbral 80 %) + botón "Cargar más" en desktop/web + fila de error con "Reintentar".
- Web/desktop: hover/cursor, `Scrollbar`, drag con mouse, foco/teclado, ancho máximo centrado, `usePathUrlStrategy()`, títulos.
- Material 3, `ColorScheme.fromSeed`, claro/oscuro, `Semantics`.
- Tema en `core/ui/theme`; widgets solo usan tokens.

## 8. Fases

- [x] **0 Bootstrap** — `flutter create` (ios/android/web), `analysis_options`, deps, estructura, `AppConfig`, tema, Makefile. `pub get` + `build_runner` limpios con todas las deps (riesgo: `analyzer` compartido entre `drift_dev`, `freezed`, `injectable_generator`, `json_serializable`).
- [x] **1 Core** — `Failure`/`Result`/excepciones, Dio, DI, observabilidad, Drift + validar web wasm.
- [x] **2 Data/Domain** — DTOs, mappers, entidades, datasources, repository con política de caché, use cases + sus tests.
- [x] **3 Cubits** — list y detail + tests con `mocktail`.
- [x] **4 UI lista** — grid responsive, paginación, estados, skeleton, banner offline, hover.
- [x] **5 UI detalle + navegación** — go_router, deep link, landscape, master-detail.
- [x] **6 Pulido** — scrollbar, teclado, tema oscuro, overflow en varios tamaños, prueba en Chrome + 1 dispositivo.
- [x] **7 Tests restantes + CI** — widget tests (400/800/1280 px), GitHub Actions (`analyze`, `test`, `build web`).
- [x] **8 README** + capturas + limpieza.
- [x] **9 Diferenciales** — especie y cadena evolutiva, búsqueda local sobre lo ya descargado con debounce, filtro por tipo, favoritos en Drift, rediseño de UI.

Si aprieta el tiempo se recorta en este orden: master-detail, skeletons, tema oscuro, CI. Nunca los tests de repository/cubit ni el offline.

## 9. Setup de plataformas
- Android: permiso `INTERNET` en el manifest **main** (por defecto solo está en debug).
- iOS: landscape habilitado en `Info.plist`.
- Web: título/meta/favicon en `index.html`, `usePathUrlStrategy`, wasm de Drift, COOP/COEP (IndexedDB como fallback), verificar CORS de sprites con CanvasKit.
- SDK fijado en `.fvmrc` y en CI (Flutter 3.50.3 / Dart 3.14.3).

## 10. Git
Rama `feature/pokedex` desde `develop`, PR a `main`. Conventional Commits (`feat(scope):`, `test:`, `chore:`, `docs:`, `refactor:`), un commit por unidad revisable, tests en el mismo commit que el código que cubren, sin commits "wip". `commitlint` (hook o CI) según costo en Fase 0.

## 11. Verificación end-to-end
- `flutter analyze` sin warnings; `dart format --set-exit-if-changed .`; `flutter test --coverage` verde.
- `flutter run -d chrome` y en un emulador: paginar (20 en 20), abrir detalle, rotar, redimensionar web (400/800/1280), abrir `/pokemon/25` directo.
- Offline: cargar 2–3 páginas → modo offline (DevTools o modo avión) → reiniciar → lista y detalles visitados visibles con banner; un detalle no visitado muestra error con retry.
- `flutter build web` y build Android debug OK.

## 12. Desviaciones respecto del plan original
- Sin `bloc_test`: los cubits se testean con `mocktail` y expectativas sobre el stream.
- Stack final: Flutter 3.50.3 / Dart 3.14.3 (fvm). Se migró de `package:flutter/material.dart` a `material_ui` (deprecación de la 3.50) y se actualizaron Gradle 9.5 / AGP 9.3.1 / Kotlin 2.4.
- `connectivity_plus` solo como pista: el estado offline sigue saliendo del resultado del request y el plugin únicamente dispara el reintento del listado al volver la conexión.
- Una sola página sirve `/` y `/pokemon/:id` (rutas hermanas con la misma page key) para conservar scroll y paginación; el layout se decide por ancho.
- Notas del README (`readme-notes.md`) se volcaron directamente en el README final.
