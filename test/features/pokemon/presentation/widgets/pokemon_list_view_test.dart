import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_grid_skeleton.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/pokemon_mocks.dart';
import '../../../../helpers/pump_app.dart';

PokemonListState _success({bool fromCache = false, bool hasMore = false}) {
  return PokemonListState(
    status: PokemonListStatus.success,
    items: [bulbasaurSummary, pikachuSummary],
    hasMore: hasMore,
    isFromCache: fromCache,
  );
}

void main() {
  late FakePokemonListCubit cubit;
  int? selected;

  Future<void> pump(WidgetTester tester, PokemonListState state) async {
    setScreenSize(tester, const Size(400, 800));
    cubit = FakePokemonListCubit(state);
    selected = null;
    await pumpApp(
      tester,
      Scaffold(body: PokemonListView(onSelect: (id) => selected = id)),
      list: cubit,
    );
  }

  testWidgets('shows a skeleton while loading', (tester) async {
    await pump(
      tester,
      const PokemonListState(status: PokemonListStatus.loading),
    );

    expect(find.byType(PokemonGridSkeleton), findsOneWidget);
  });

  testWidgets('shows the error with a retry that calls the cubit', (
    tester,
  ) async {
    await pump(
      tester,
      const PokemonListState(
        status: PokemonListStatus.failure,
        failure: NetworkFailure(),
      ),
    );

    expect(find.textContaining('No connection'), findsOneWidget);
    await tester.tap(find.text('Retry'));

    expect(cubit.calls, ['retry']);
  });

  testWidgets('shows the empty state', (tester) async {
    await pump(
      tester,
      const PokemonListState(status: PokemonListStatus.success),
    );

    expect(find.text('No Pokémon yet'), findsOneWidget);
  });

  testWidgets('shows the pokemon and reports the tapped id', (tester) async {
    await pump(tester, _success());

    expect(find.text('Bulbasaur'), findsOneWidget);
    expect(find.text('#025'), findsOneWidget);

    await tester.tap(find.text('Pikachu'));
    expect(selected, 25);
  });

  testWidgets('swaps the grid for a skeleton while refreshing', (tester) async {
    await pump(tester, _success().copyWith(isRefreshing: true));

    expect(find.byType(PokemonGridSkeleton), findsOneWidget);
    expect(find.text('Bulbasaur'), findsNothing);

    cubit.emit(_success());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(PokemonGridSkeleton), findsNothing);
    expect(find.text('Bulbasaur'), findsOneWidget);
  });

  testWidgets('shows the offline banner only for cached data', (tester) async {
    await pump(tester, _success());
    expect(find.textContaining('Offline'), findsNothing);

    await pump(tester, _success(fromCache: true));
    expect(find.textContaining('Offline'), findsOneWidget);
  });

  testWidgets('shows the footer error and retries loading more', (
    tester,
  ) async {
    await pump(
      tester,
      _success(hasMore: true).copyWith(loadMoreFailure: const NetworkFailure()),
    );

    expect(find.text('Could not load more Pokémon.'), findsOneWidget);
    await tester.tap(find.text('Retry'));

    expect(cubit.calls, ['loadMore']);
  });

  testWidgets('asks for more when the content does not fill the screen', (
    tester,
  ) async {
    await pump(tester, _success(hasMore: true));
    await tester.pump();

    expect(cubit.calls, contains('loadMore'));
  });
}
