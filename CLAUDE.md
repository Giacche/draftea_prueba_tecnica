# Pokédex — prueba técnica Draftea

App Flutter (iOS/Android/Web) sobre PokéAPI. Spec: `docs/specs.md`. Plan por fases: `docs/plan.md`. Reglas de código: `docs/golden-rules.md`. Notas del README: `docs/readme-notes.md`.

## Reglas
- Seguir `docs/golden-rules.md` y la arquitectura de `docs/plan.md` (Cubit como ViewModel, Clean Architecture feature-first, Drift, get_it/injectable, freezed).
- Código, comentarios y commits en inglés; README en español.
- Comentarios solo cuando el código no puede explicar el porqué, una línea.
- Nunca mencionar en código, comentarios, docs, README, commits ni PRs ningún otro repositorio ni proyecto externo como referencia.
- No hacer commit/push sin que se pida.
- Actualizar los checkboxes de `docs/plan.md` al cerrar cada fase.

## Comandos
- `flutter pub get`, `flutter pub run build_runner build --delete-conflicting-outputs`
- `flutter analyze`, `flutter test`
- `flutter run -d chrome`
