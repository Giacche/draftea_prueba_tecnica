import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_catalog.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_ids_by_type.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/watch_favorites.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockCatalog extends Mock implements GetPokemonCatalog;

class _MockIdsByType extends Mock implements GetPokemonIdsByType;

class _MockWatch extends Mock implements WatchFavorites;

void main() {
  late _MockCatalog catalog;
  late _MockIdsByType idsByType;
  late _MockWatch watch;
  late StreamController<List<PokemonSummary>> favorites;
  late PokemonSearchCubit cubit;

  setUp(() {
    catalog = _MockCatalog();
    idsByType = _MockIdsByType();
    watch = _MockWatch();
    favorites = StreamController<List<PokemonSummary>>.broadcast();
    when(() => watch()).thenAnswer((_) => favorites.stream);
    when(() => catalog()).thenAnswer(
      (_) async => const Success(Fetched([bulbasaurSummary, pikachuSummary])),
    );
    cubit = PokemonSearchCubit(catalog, idsByType, watch);
  });

  tearDown(() async {
    await cubit.close();
    await favorites.close();
  });

  test('is inactive and does not touch the network until a filter is set', () {
    expect(cubit.state.isActive, isFalse);
    verifyNever(() => catalog());
  });

  test('filters the catalog by name', () async {
    await cubit.setQuery('pika');

    expect(cubit.state.status, PokemonSearchStatus.ready);
    expect(cubit.state.results, [pikachuSummary]);
  });

  test('downloads the catalog only once', () async {
    await cubit.setQuery('p');
    await cubit.setQuery('pi');

    verify(() => catalog()).called(1);
  });

  test('going back to an empty query returns to the regular list', () async {
    await cubit.setQuery('pika');
    await cubit.setQuery('');

    expect(cubit.state.isActive, isFalse);
    expect(cubit.state.results, isEmpty);
  });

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
    await cubit.setQuery('pika');

    expect(cubit.state.results, isEmpty);
    expect(cubit.state.status, PokemonSearchStatus.ready);
  });

  test(
    'favorites only works without the catalog and follows changes',
    () async {
      await cubit.toggleFavoritesOnly();
      expect(cubit.state.results, isEmpty);

      favorites.add([pikachuSummary]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.results, [pikachuSummary]);
      verifyNever(() => catalog());
    },
  );

  test('exposes a failure and recovers on retry', () async {
    when(() => catalog())
        .thenAnswer((_) async => const Failed(NetworkFailure()));

    await cubit.setQuery('pika');
    expect(cubit.state.status, PokemonSearchStatus.failure);
    expect(cubit.state.failure, const NetworkFailure());

    when(() => catalog())
        .thenAnswer((_) async => const Success(Fetched([pikachuSummary])));
    await cubit.retry();

    expect(cubit.state.status, PokemonSearchStatus.ready);
    expect(cubit.state.results, [pikachuSummary]);
  });

  test('flags results served from the cache', () async {
    when(() => catalog()).thenAnswer(
      (_) async => const Success(Fetched([pikachuSummary], isFromCache: true)),
    );

    await cubit.setQuery('pika');

    expect(cubit.state.isFromCache, isTrue);
  });

  test('clear resets every filter', () async {
    await cubit.setQuery('pika');
    await cubit.toggleFavoritesOnly();
    await cubit.clear();

    expect(cubit.state, const PokemonSearchState());
  });
}
