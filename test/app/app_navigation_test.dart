import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/app/app.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';

import '../helpers/fakes.dart';
import '../helpers/pokemon_mocks.dart';
import '../helpers/pump_app.dart';

void main() {
  const listState = PokemonListState(
    status: PokemonListStatus.success,
    items: [bulbasaurSummary, pikachuSummary],
  );

  Future<List<int>> pump(
    WidgetTester tester, {
    required Size size,
    String location = '/',
  }) async {
    setScreenSize(tester, size);
    final detailLoads = <int>[];
    await registerFakeCubits(
      list: FakePokemonListCubit(listState),
      detail: const PokemonDetailState.success(detail: pikachuDetail),
      onDetailCreated: (cubit) => detailLoads.add(detailLoads.length),
    );
    await tester.pumpWidget(PokedexApp(initialLocation: location));
    await tester.settle();
    return detailLoads;
  }

  testWidgets('phone: list -> detail -> back to the list', (tester) async {
    await pump(tester, size: const Size(400, 800));
    expect(find.byType(PokemonListView), findsOneWidget);

    await tester.tap(find.text('Pikachu'));
    await tester.settle();
    expect(find.byType(PokemonDetailContent), findsOneWidget);
    expect(find.byType(PokemonListView), findsNothing);

    await tester.tap(find.byType(BackButton));
    await tester.settle();
    expect(find.byType(PokemonListView), findsOneWidget);
    expect(find.byType(PokemonDetailContent), findsNothing);
  });

  testWidgets('system back from the detail returns to the list', (
    tester,
  ) async {
    await pump(tester, size: const Size(400, 800), location: '/pokemon/25');
    expect(find.byType(PokemonDetailContent), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.settle();

    expect(find.byType(PokemonListView), findsOneWidget);
    expect(find.byType(PokemonDetailContent), findsNothing);
  });

  testWidgets('desktop: selecting a card shows the detail beside the list', (
    tester,
  ) async {
    await pump(tester, size: const Size(1280, 800));
    expect(find.text('Select a Pokémon'), findsOneWidget);

    await tester.tap(find.text('Pikachu'));
    await tester.settle();

    expect(find.byType(PokemonListView), findsOneWidget);
    expect(find.byType(PokemonDetailContent), findsOneWidget);
  });

  testWidgets('deep link to a pokemon opens its detail', (tester) async {
    await pump(tester, size: const Size(400, 800), location: '/pokemon/25');

    expect(find.byType(PokemonDetailContent), findsOneWidget);
  });

  testWidgets('deep link on desktop shows list and detail', (tester) async {
    await pump(tester, size: const Size(1280, 800), location: '/pokemon/25');

    expect(find.byType(PokemonListView), findsOneWidget);
    expect(find.byType(PokemonDetailContent), findsOneWidget);
  });

  testWidgets('an invalid id falls back to the list', (tester) async {
    await pump(tester, size: const Size(400, 800), location: '/pokemon/abc');

    expect(find.byType(PokemonListView), findsOneWidget);
  });

  testWidgets('resizing from desktop to phone keeps the selected detail', (
    tester,
  ) async {
    await pump(tester, size: const Size(1280, 800), location: '/pokemon/25');

    setScreenSize(tester, const Size(400, 800));
    await tester.settle();

    expect(find.byType(PokemonDetailContent), findsOneWidget);
    expect(find.byType(PokemonListView), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
