import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokedex_page.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/pokemon_mocks.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  const listState = PokemonListState(
    status: PokemonListStatus.success,
    items: [bulbasaurSummary, pikachuSummary],
  );

  Future<void> pump(
    WidgetTester tester, {
    required Size size,
    int? selectedId,
  }) async {
    setScreenSize(tester, size);
    final list = FakePokemonListCubit(listState);
    await registerFakeCubits(
      list: list,
      detail: const PokemonDetailState.success(detail: pikachuDetail),
    );
    await pumpApp(tester, PokedexPage(selectedId: selectedId), list: list);
  }

  group('compact (phone)', () {
    testWidgets('shows only the list', (tester) async {
      await pump(tester, size: const Size(400, 800));

      expect(find.byType(PokemonListView), findsOneWidget);
      expect(find.byType(PokemonDetailContent), findsNothing);
      expect(find.text('Select a Pokémon'), findsNothing);
    });

    testWidgets('shows the full screen detail when a pokemon is selected', (
      tester,
    ) async {
      await pump(tester, size: const Size(400, 800), selectedId: 25);

      expect(find.byType(PokemonListView), findsNothing);
      expect(find.byType(PokemonDetailContent), findsOneWidget);
    });

    testWidgets('the detail fills the screen under the back button', (
      tester,
    ) async {
      await pump(tester, size: const Size(400, 800), selectedId: 25);

      expect(
        tester.getSize(find.byType(PokemonDetailContent)),
        const Size(400, 800),
      );
      expect(tester.getSize(find.byType(BackButton)).width, lessThan(80));
    });
  });

  group('medium (tablet / landscape phone)', () {
    testWidgets('keeps the list and uses more columns than compact', (
      tester,
    ) async {
      await pump(tester, size: const Size(800, 600));

      expect(find.byType(PokemonListView), findsOneWidget);
      final first = tester.getTopLeft(find.text('Bulbasaur'));
      final second = tester.getTopLeft(find.text('Pikachu'));
      expect(second.dy, first.dy, reason: 'both cards on the same row');
    });
  });

  group('expanded (desktop)', () {
    testWidgets('shows list and an empty detail placeholder', (tester) async {
      await pump(tester, size: const Size(1280, 800));

      expect(find.byType(PokemonListView), findsOneWidget);
      expect(find.text('Select a Pokémon'), findsOneWidget);
    });

    testWidgets('shows list and detail side by side', (tester) async {
      await pump(tester, size: const Size(1280, 800), selectedId: 25);

      expect(find.byType(PokemonListView), findsOneWidget);
      expect(find.byType(PokemonDetailContent), findsOneWidget);
      expect(find.text('Select a Pokémon'), findsNothing);
    });
  });
}
