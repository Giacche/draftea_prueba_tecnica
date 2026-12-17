import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/toggle_favorite.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/watch_favorites.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/favorites_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_state.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockWatch extends Mock implements WatchFavorites;

class _MockToggle extends Mock implements ToggleFavorite;

class _MockGetSpecies extends Mock implements GetPokemonSpecies;

void main() {
  group('FavoritesCubit', () {
    late StreamController<List<PokemonSummary>> stream;
    late _MockToggle toggle;
    late FavoritesCubit cubit;

    setUpAll(() => registerFallbackValue(pikachuSummary));

    setUp(() {
      stream = StreamController<List<PokemonSummary>>.broadcast();
      final watch = _MockWatch();
      toggle = _MockToggle();
      when(watch.call).thenAnswer((_) => stream.stream);
      when(() => toggle(any())).thenAnswer((_) async {});
      cubit = FavoritesCubit(watch, toggle);
    });

    tearDown(() async {
      await cubit.close();
      await stream.close();
    });

    test('mirrors the stored favorites', () async {
      stream.add([pikachuSummary]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.items, [pikachuSummary]);
      expect(cubit.state.contains(25), isTrue);
      expect(cubit.state.contains(1), isFalse);
    });

    test('delegates toggling to the use case', () async {
      await cubit.toggle(pikachuSummary);

      verify(() => toggle(pikachuSummary)).called(1);
    });
  });

  group('PokemonSpeciesCubit', () {
    const species = PokemonSpecies(
      descriptions: {'en': 'text'},
      genera: {'en': 'Mouse Pokémon'},
      isLegendary: false,
      isMythical: false,
    );
    late _MockGetSpecies getSpecies;
    late PokemonSpeciesCubit cubit;

    setUp(() {
      getSpecies = _MockGetSpecies();
      cubit = PokemonSpeciesCubit(getSpecies);
    });

    tearDown(() => cubit.close());

    test('emits loading then success', () async {
      when(() => getSpecies(25))
          .thenAnswer((_) async => const Success(Fetched(species)));

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([
          const PokemonSpeciesState.loading(),
          const PokemonSpeciesState.success(species: species),
        ]),
      );
      await cubit.load(25);
      await expectation;
    });

    test('emits a failure', () async {
      when(() => getSpecies(25))
          .thenAnswer((_) async => const Failed(NetworkFailure()));

      await cubit.load(25);

      expect(cubit.state, const PokemonSpeciesState.failure(NetworkFailure()));
    });
  });
}
