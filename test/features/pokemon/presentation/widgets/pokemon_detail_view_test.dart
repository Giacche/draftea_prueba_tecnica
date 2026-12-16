import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_skeleton.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_view.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/pokemon_mocks.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  late FakePokemonDetailCubit cubit;

  Future<void> pump(
    WidgetTester tester,
    PokemonDetailState state, {
    Size size = const Size(400, 800),
  }) async {
    setScreenSize(tester, size);
    cubit = FakePokemonDetailCubit(state);
    await pumpApp(
      tester,
      Scaffold(
        body: BlocProvider<PokemonDetailCubit>.value(
          value: cubit,
          child: const PokemonDetailView(pokemonId: 25),
        ),
      ),
      list: FakePokemonListCubit(),
    );
  }

  testWidgets('shows a skeleton while loading', (tester) async {
    await pump(tester, const PokemonDetailState.loading());

    expect(find.byType(PokemonDetailSkeleton), findsOneWidget);
  });

  testWidgets('shows the error and retries loading the same pokemon', (
    tester,
  ) async {
    await pump(tester, const PokemonDetailState.failure(NotFoundFailure()));

    expect(find.text('We could not find that Pokémon.'), findsOneWidget);
    await tester.tap(find.text('Retry'));

    expect(cubit.loaded, [25]);
  });

  testWidgets('shows name, types, measures, abilities and stats', (
    tester,
  ) async {
    await pump(
      tester,
      const PokemonDetailState.success(detail: pikachuDetail),
    );

    expect(find.text('Pikachu'), findsOneWidget);
    expect(find.text('Electric'), findsOneWidget);
    expect(find.text('0.4 m'), findsOneWidget);
    expect(find.text('6.0 kg'), findsOneWidget);
    expect(find.text('Lightning Rod'), findsOneWidget);
    expect(find.text('Hp'), findsOneWidget);
    expect(find.text('35'), findsOneWidget);
  });

  testWidgets('shows the offline banner for cached details', (tester) async {
    await pump(
      tester,
      const PokemonDetailState.success(
        detail: pikachuDetail,
        isFromCache: true,
      ),
    );

    expect(find.textContaining('Offline'), findsOneWidget);
  });

  group('responsive layout without overflow', () {
    const sizes = {
      'phone portrait': Size(360, 740),
      'phone landscape': Size(740, 360),
      'tablet': Size(820, 1180),
      'desktop': Size(1440, 900),
    };

    for (final entry in sizes.entries) {
      testWidgets(entry.key, (tester) async {
        await pump(
          tester,
          const PokemonDetailState.success(detail: pikachuDetail),
          size: entry.value,
        );

        expect(tester.takeException(), isNull);
        expect(find.text('Pikachu'), findsOneWidget);
      });
    }

    testWidgets('puts the image beside the data when there is room', (
      tester,
    ) async {
      await pump(
        tester,
        const PokemonDetailState.success(detail: pikachuDetail),
        size: const Size(900, 400),
      );

      final image = tester.getTopLeft(
        find.byType(Image).first.evaluate().isEmpty
            ? find.byType(DecoratedBox).first
            : find.byType(Image).first,
      );
      final name = tester.getTopLeft(find.text('Pikachu'));

      expect(name.dx, greaterThan(image.dx + 100));
    });
  });
}
