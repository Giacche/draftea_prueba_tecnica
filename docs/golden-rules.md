# Reglas de código

## Formato y lints
- Trailing commas; líneas ≤ 80 columnas; `const` donde se pueda.
- Imports absolutos `package:pokedex_app/...`, ordenados, sin imports sin usar.
- `flutter analyze` sin warnings (`very_good_analysis`).
- Usar siempre `flutter` (no `dart` suelto). Tras cambiar DTOs, states o DI: `flutter pub run build_runner build --delete-conflicting-outputs`. No editar `*.g.dart` / `*.freezed.dart`.

## Arquitectura
- Flujo: `Page/Widget → Cubit → UseCase → Repository (abstract) → RepositoryImpl → RemoteDS | LocalDS`. Solo dependencias hacia abajo.
- `domain` no importa Flutter, Dio ni Drift.
- Un `try/catch` de excepciones de datos únicamente en `RepositoryImpl`; hacia arriba solo `Result<T>` con `Failure`.
- Prohibido `catch (_)`; todo error se reporta (`ErrorReporter`) o se propaga tipado.
- Una clase por archivo; DTOs `*_dto.dart`, estados `*_state.dart`.

## Estado y UI
- Estado inmutable con `freezed` y `copyWith`; el Cubit es la única vía de mutación.
- Sin `setState` ni estado local en pantallas (excepción: controllers con `dispose`).
- Widgets sin lógica: los callbacks delegan al Cubit.
- Siempre loading (skeleton), error (con retry) y empty.
- Sin strings (l10n), colores ni spacing hardcodeados: tokens de `core/ui/theme` y `Theme.of(context)`.
- Cubits: chequear `isClosed` antes de `emit`; evitar requests duplicados.

## Testing
- Espejo de `lib/` en `test/`, sufijo `_test.dart`, nombres descriptivos, `group()` por unidad.
- Deterministas: sin red ni timers reales.
- Helpers compartidos en `test/helpers/`; datos de prueba reutilizables.
- Round-trip `toJson` → `fromJson` por DTO.
- Test de regresión por cada bug corregido.

## Git
- Conventional Commits en minúscula: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `ci`, `build`, `style`, `perf`.
- Un commit por cambio lógico, con sus tests.
- No hacer push, force-push ni reset duro sin confirmación.
