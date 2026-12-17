import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Single place that knows the detail route, so widgets deep in the tree can
/// open a Pokémon without importing the page.
void openPokemon(BuildContext context, int id) => context.go('/pokemon/$id');
