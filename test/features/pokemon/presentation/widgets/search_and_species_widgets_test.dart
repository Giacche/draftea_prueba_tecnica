import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/favorites_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/favorite_button.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_browser.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_results_grid.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/species_section.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/pokemon_mocks.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final list = FakePokemonListCubit(
    const PokemonListState(
      status: PokemonListStatus.success,
      items: [bulbasaurSummary],
    ),
  );

  group('PokemonBrowser', () {
    testWidgets('shows the paginated list while nothing is filtered', (
      tester,
    ) async {
      setScreenSize(tester, const Size(400, 800));
      await pumpApp(
        tester,
        Scaffold(body: PokemonBrowser(onSelect: (_) {})),
        list: list,
      );

      expect(find.byType(PokemonListView), findsOneWidget);
      expect(find.byType(PokemonResultsGrid), findsNothing);
    });

    testWidgets('typing and tapping filters forwards to the cubit', (
      tester,
    ) async {
      setScreenSize(tester, const Size(400, 800));
      final search = FakePokemonSearchCubit();
      await pumpApp(
        tester,
        Scaffold(body: PokemonBrowser(onSelect: (_) {})),
        list: list,
        search: search,
      );

      await tester.enterText(find.byType(TextField), 'pika');
      await tester.tap(find.text('Favorites'));
      await tester.tap(find.text('Normal'));

      expect(search.calls, ['query:pika', 'favorites', 'type:normal']);
    });

    testWidgets('the search bar spans the whole width on wide screens', (
      tester,
    ) async {
      setScreenSize(tester, const Size(1200, 600));
      await pumpApp(
        tester,
        Scaffold(body: PokemonBrowser(onSelect: (_) {})),
        list: list,
      );

      expect(tester.getSize(find.byType(SearchBar)).width, 1200 - 32);
    });

    testWidgets('shows the results grid and the empty state', (tester) async {
      setScreenSize(tester, const Size(400, 800));
      final search = FakePokemonSearchCubit(
        const PokemonSearchState(
          query: 'pi',
          status: PokemonSearchStatus.ready,
          results: [pikachuSummary],
        ),
      );
      await pumpApp(
        tester,
        Scaffold(body: PokemonBrowser(onSelect: (_) {})),
        list: list,
        search: search,
      );
      await tester.settle();

      expect(find.byType(PokemonResultsGrid), findsOneWidget);
      expect(find.text('Pikachu'), findsOneWidget);

      search.emit(
        const PokemonSearchState(
          query: 'zz',
          status: PokemonSearchStatus.ready,
        ),
      );
      await tester.settle();

      expect(find.text('No Pokémon found'), findsOneWidget);
    });

    testWidgets('explains an empty favorites list', (tester) async {
      setScreenSize(tester, const Size(400, 800));
      await pumpApp(
        tester,
        Scaffold(body: PokemonBrowser(onSelect: (_) {})),
        list: list,
        search: FakePokemonSearchCubit(
          const PokemonSearchState(
            favoritesOnly: true,
            status: PokemonSearchStatus.ready,
          ),
        ),
      );
      await tester.settle();

      expect(find.text('No favorites yet'), findsOneWidget);
    });

    testWidgets('offers a retry when the catalog fails', (tester) async {
      setScreenSize(tester, const Size(400, 800));
      final search = FakePokemonSearchCubit(
        const PokemonSearchState(
          query: 'pi',
          status: PokemonSearchStatus.failure,
          failure: NetworkFailure(),
        ),
      );
      await pumpApp(
        tester,
        Scaffold(body: PokemonBrowser(onSelect: (_) {})),
        list: list,
        search: search,
      );

      await tester.tap(find.text('Retry'));

      expect(search.calls, ['retry']);
    });
  });

  group('FavoriteButton', () {
    testWidgets('reflects the state and toggles on tap', (tester) async {
      final favorites = FakeFavoritesCubit(
        const FavoritesState([pikachuSummary]),
      );
      await pumpApp(
        tester,
        const Scaffold(
          body: FavoriteButton(pokemon: pikachuSummary, color: Colors.red),
        ),
        list: list,
        favorites: favorites,
      );

      expect(find.byTooltip('Remove from favorites'), findsOneWidget);

      await tester.tap(find.byType(IconButton));

      expect(favorites.toggled, [pikachuSummary]);
    });

    testWidgets('shows the add action for a non favorite', (tester) async {
      await pumpApp(
        tester,
        const Scaffold(
          body: FavoriteButton(pokemon: pikachuSummary, color: Colors.red),
        ),
        list: list,
      );

      expect(find.byTooltip('Add to favorites'), findsOneWidget);
    });
  });

  group('species sections', () {
    const chain = EvolutionNode(
      id: 172,
      name: 'pichu',
      children: [
        EvolutionNode(
          id: 25,
          name: 'pikachu',
          minLevel: 16,
          children: [
            EvolutionNode(id: 26, name: 'raichu', item: 'thunder-stone'),
          ],
        ),
      ],
    );
    const species = PokemonSpecies(
      descriptions: {'en': 'It stores electricity.', 'es': 'Almacena energía.'},
      genera: {'en': 'Mouse Pokémon', 'es': 'Pokémon Ratón'},
      isLegendary: false,
      isMythical: true,
      habitat: 'forest',
      evolutionChain: chain,
    );

    Future<void> pump(
      WidgetTester tester,
      PokemonSpeciesState state, {
      Locale locale = const Locale('en'),
    }) async {
      setScreenSize(tester, const Size(500, 900));
      await pumpApp(
        tester,
        Scaffold(
          body: ListView(
            children: const [
              SpeciesIntro(pokemonId: 25),
              EvolutionSection(currentId: 25),
            ],
          ),
        ),
        list: list,
        species: FakePokemonSpeciesCubit(state),
        locale: locale,
      );
      await tester.settle();
    }

    testWidgets('shows text, badges and the evolution line', (tester) async {
      await pump(tester, const PokemonSpeciesState.success(species: species));

      expect(find.text('Mouse Pokémon'), findsOneWidget);
      expect(find.text('It stores electricity.'), findsOneWidget);
      expect(find.text('Mythical'), findsOneWidget);
      expect(find.text('Habitat: Forest'), findsOneWidget);
      expect(find.text('Pichu'), findsOneWidget);
      expect(find.text('Raichu'), findsOneWidget);
      expect(find.text('Lv. 16'), findsOneWidget);
      expect(find.text('Thunder Stone'), findsOneWidget);
    });

    testWidgets('uses the app language for the text', (tester) async {
      await pump(
        tester,
        const PokemonSpeciesState.success(species: species),
        locale: const Locale('es'),
      );

      expect(find.text('Almacena energía.'), findsOneWidget);
      expect(find.text('Nv. 16'), findsOneWidget);
    });

    testWidgets('lays wide evolution lines out as a grid', (tester) async {
      await pump(
        tester,
        const PokemonSpeciesState.success(
          species: PokemonSpecies(
            descriptions: {},
            genera: {},
            isLegendary: false,
            isMythical: false,
            evolutionChain: EvolutionNode(
              id: 133,
              name: 'eevee',
              children: [
                EvolutionNode(id: 134, name: 'vaporeon', item: 'water-stone'),
                EvolutionNode(id: 135, name: 'jolteon', item: 'thunder-stone'),
                EvolutionNode(id: 136, name: 'flareon', item: 'fire-stone'),
                EvolutionNode(id: 196, name: 'espeon'),
              ],
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      for (final name in [
        'Eevee',
        'Vaporeon',
        'Jolteon',
        'Flareon',
        'Espeon',
      ]) {
        expect(find.text(name), findsOneWidget);
      }
      expect(find.text('Water Stone'), findsOneWidget);
    });

    testWidgets('says when a Pokémon does not evolve', (tester) async {
      await pump(
        tester,
        const PokemonSpeciesState.success(
          species: PokemonSpecies(
            descriptions: {},
            genera: {},
            isLegendary: false,
            isMythical: false,
            evolutionChain: EvolutionNode(id: 25, name: 'pikachu'),
          ),
        ),
      );

      expect(find.text('This Pokémon does not evolve.'), findsOneWidget);
    });

    testWidgets('hides evolutions and offers a retry when loading fails', (
      tester,
    ) async {
      await pump(tester, const PokemonSpeciesState.failure(NetworkFailure()));

      expect(find.text('Evolution'), findsNothing);
      expect(find.text('Could not load the Pokédex entry.'), findsOneWidget);
    });
  });
}
