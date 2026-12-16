import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokedex_page.dart';

/// Both routes share one page key so the list keeps its state (scroll,
/// loaded pages) while the selection changes. They are siblings, not nested:
/// a nested route would stack two pages with the same key.
const ValueKey<String> _pokedexPageKey = ValueKey<String>('pokedex');

GoRouter createRouter({String initialLocation = '/'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => const NoTransitionPage(
          key: _pokedexPageKey,
          child: PokedexPage(),
        ),
      ),
      GoRoute(
        path: '/pokemon/:id',
        redirect: (context, state) =>
            int.tryParse(state.pathParameters['id'] ?? '') == null ? '/' : null,
        pageBuilder: (context, state) => NoTransitionPage(
          key: _pokedexPageKey,
          child: PokedexPage(
            selectedId: int.parse(state.pathParameters['id']!),
          ),
        ),
      ),
    ],
  );
}
