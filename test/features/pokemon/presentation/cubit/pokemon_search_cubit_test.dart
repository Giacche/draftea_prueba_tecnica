import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_downloaded_pokemon.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_ids_by_type.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/watch_favorites.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockDownloaded extends Mock implements GetDownloadedPokemon;

class _MockIdsByType extends Mock implements GetPokemonIdsByType;

class _MockWatch extends Mock implements WatchFavorites;

const _debounce = Duration(milliseconds: 20);

void main() {
  late _MockDownloaded downloaded;
  late _MockIdsByType idsByType;
  late _MockWatch watch;
  late StreamController<List<PokemonSummary>> favorites;
  late PokemonSearchCubit cubit;

  /// Types and waits until the debounce has fired and the search finished.
  Future<void> type(String text) async {
    await cubit.setQuery(text);
    await Future<void>.delayed(_debounce * 3);
  }

  setUp(() {
    downloaded = _MockDownloaded();
    idsByType = _MockIdsByType();
    watch = _MockWatch();
    favorites = StreamController<List<PokemonSummary>>.broadcast();
    when(() => watch()).thenAnswer((_) => favorites.stream);
    when(() => downloaded()).thenAnswer(
      (_) async => const Success([bulbasaurSummary, pikachuSummary]),
    );
    cubit = PokemonSearchCubit(downloaded, idsByType, watch)
      ..debounce = _debounce;
  });

  tearDown(() async {
    await cubit.close();
    await favorites.close();
  });

  test('is inactive and reads nothing until a filter is set', () {
    expect(cubit.state.isActive, isFalse);
    verifyNever(() => downloaded());
  });

  test('filters the downloaded Pokémon by name', () async {
    await type('pika');

    expect(cubit.state.status, PokemonSearchStatus.ready);
    expect(cubit.state.results, [pikachuSummary]);
  });

  group('debounce', () {
    test('keeps the text at once but waits for a pause to search', () async {
      await cubit.setQuery('pika');

      expect(cubit.state.query, 'pika');
      expect(cubit.state.status, PokemonSearchStatus.idle);
      verifyNever(() => downloaded());

      await Future<void>.delayed(_debounce * 3);
      expect(cubit.state.results, [pikachuSummary]);
    });

    test('searches once for a burst of keystrokes', () async {
      await cubit.setQuery('p');
      await cubit.setQuery('pi');
      await cubit.setQuery('pik');
      await Future<void>.delayed(_debounce * 3);

      verify(() => downloaded()).called(1);
      expect(cubit.state.results, [pikachuSummary]);
    });

    test('an empty query is applied immediately', () async {
      await type('pika');
      await cubit.setQuery('');

      expect(cubit.state.isActive, isFalse);
      expect(cubit.state.results, isEmpty);
    });

    test('a filter chip cancels a pending search', () async {
      await cubit.setQuery('pika');
      await cubit.toggleFavoritesOnly();
      await Future<void>.delayed(_debounce * 3);

      verifyNever(() => downloaded());
    });
  });

  test(
    'never goes to the network for the list, only the local store',
    () async {
      await type('p');
      await type('pi');

      verify(() => downloaded()).called(2);
      verifyNever(() => idsByType(any()));
    },
  );

  test('filters by type and caches the ids per type', () async {
    when(() => idsByType('electric'))
        .thenAnswer((_) async => const Success(Fetched({25})));

    await cubit.selectType('electric');
    expect(cubit.state.results, [pikachuSummary]);

    await cubit.selectType('electric');
    expect(cubit.state.type, isNull);
    await cubit.selectType('electric');

    verify(() => idsByType('electric')).called(1);
  });

  test('a type only lists Pokémon that are already downloaded', () async {
    when(() => idsByType('electric'))
        .thenAnswer((_) async => const Success(Fetched({25, 135})));

    await cubit.selectType('electric');

    expect(cubit.state.results.map((p) => p.id), [25]);
  });

  test('type and favorites are mutually exclusive', () async {
    when(() => idsByType('electric'))
        .thenAnswer((_) async => const Success(Fetched({25})));

    await cubit.selectType('electric');
    await cubit.toggleFavoritesOnly();
    expect(cubit.state.favoritesOnly, isTrue);
    expect(cubit.state.type, isNull);

    await cubit.selectType('electric');
    expect(cubit.state.favoritesOnly, isFalse);
    expect(cubit.state.type, 'electric');
  });

  test('combines query and type', () async {
    when(() => idsByType('grass'))
        .thenAnswer((_) async => const Success(Fetched({1})));

    await cubit.selectType('grass');
    await type('pika');

    expect(cubit.state.results, isEmpty);
    expect(cubit.state.status, PokemonSearchStatus.ready);
  });

  test('favorites only reads no downloads and follows changes', () async {
    await cubit.toggleFavoritesOnly();
    expect(cubit.state.results, isEmpty);

    favorites.add([pikachuSummary]);
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.results, [pikachuSummary]);
    verifyNever(() => downloaded());
  });

  test('exposes a failure and recovers on retry', () async {
    when(() => downloaded()).thenAnswer(
      (_) async => const Failed<List<PokemonSummary>>(CacheFailure()),
    );

    await type('pika');
    expect(cubit.state.status, PokemonSearchStatus.failure);
    expect(cubit.state.failure, const CacheFailure());

    when(() => downloaded())
        .thenAnswer((_) async => const Success([pikachuSummary]));
    await cubit.retry();

    expect(cubit.state.status, PokemonSearchStatus.ready);
    expect(cubit.state.results, [pikachuSummary]);
  });

  test('flags a type filter served from the cache', () async {
    when(
      () => idsByType('electric'),
    ).thenAnswer((_) async => const Success(Fetched({25}, isFromCache: true)));

    await cubit.selectType('electric');

    expect(cubit.state.isFromCache, isTrue);
  });

  test('clear resets every filter', () async {
    await type('pika');
    await cubit.toggleFavoritesOnly();
    await cubit.clear();

    expect(cubit.state, const PokemonSearchState());
  });
}
