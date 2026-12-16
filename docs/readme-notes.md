# Notas para el README

Se completa durante el desarrollo para no improvisar al final. Estructura del README: descripción, capturas/GIF, cómo correr (mobile y web), versiones, `make gen`, tests, estructura de carpetas, y luego las 9 preguntas.

## 1. Arquitectura y escalabilidad
- Feature-first + Clean Architecture + MVVM (Cubit como ViewModel). Domain en Dart puro, capas intercambiables, DI con interfaces. Escala agregando features sin tocar `core`. Web incluida: nada de `dart:io` fuera de la capa de conexión a DB.
- _Completar con ejemplos al terminar._

## 2. Trade-offs por el timebox
- Elegido: Drift (más setup que alternativas key-value; justificación: queries por rango para paginar offline). Network-first sin stale-while-revalidate (si no alcanzó).
- Recortes reales: _completar_ (master-detail, skeletons, tema oscuro, CI…).

## 3. Estado y side-effects
- UI → Cubit → UseCase → Repository → DS. `Failure` sealed, sin excepciones sobre domain. Acoplamiento evitado por interfaces + `get_it`.

## 4. Offline y caché
- Qué se guarda (tablas), política network-first, remoto gana en conflictos, `schemaVersion`, TTL, `clearCache()`.

## 5. Flutter Web
- Decisiones: responsive por `LayoutBuilder`, URLs con `usePathUrlStrategy`, hover/scroll/teclado, ancho máximo.
- Limitaciones y mitigación: wasm de Drift (IndexedDB), caché de imágenes del navegador, CORS de sprites, tamaño de bundle, SEO (SPA).

## 6. Calidad (3 decisiones con ejemplo del repo)
- `sealed Failure/Result` en lugar de excepciones hacia arriba → `core/error/`.
- Estados `freezed` inmutables → `pokemon_list_state.dart`.
- Repository tras interfaz inyectada + `AppConfig` con defaults → `pokemon_repository.dart`, `app_config.dart`.
- _Ajustar a lo realmente implementado._

## 7. Testing
- Qué se testeó y por qué; qué falta, en orden: golden tests, integration test offline, tests de migración de DB.

## 8. Git
- Conventional Commits, un commit por unidad revisable con sus tests, rama `feature/pokedex` → PR.

## 9. Pendientes (top 3–5)
1. Búsqueda por nombre (endpoint + índice local).
2. Filtro por tipo.
3. `pokemon-species` (descripción) en el detalle.
4. Integration/golden tests.
5. Deploy web (GitHub Pages) y observabilidad real.
