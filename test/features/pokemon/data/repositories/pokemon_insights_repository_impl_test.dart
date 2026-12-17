import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/json_cache_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/evolution_chain_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_species_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/type_dto.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/cached_resource.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/pokemon_insights_repository_impl.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockRemote extends Mock implements PokemonRemoteDataSource;

class _MockCache extends Mock implements JsonCacheDataSource;

class _MockReporter extends Mock implements ErrorReporter;

void main() {
  late _MockRemote remote;
  late PokemonInsightsRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    final cache = _MockCache();
    when(() => cache.read(any())).thenAnswer((_) async => null);
    when(() => cache.write(any(), any())).thenAnswer((_) async {});
    repository = PokemonInsightsRepositoryImpl(
      remote,
      CachedResource(cache, _MockReporter()),
    );
    when(() => remote.fetchSpecies(25))
        .thenAnswer((_) async => PokemonSpeciesDto.fromJson(speciesJson));
  });

  test('getSpecies attaches the resolved evolution chain', () async {
    when(
      () => remote.fetchEvolutionChain(10),
    ).thenAnswer((_) async => EvolutionChainDto.fromJson(evolutionChainJson));

    final species = (await repository.getSpecies(25)).valueOrNull!.data;

    expect(species.evolutionChain?.name, 'pichu');
    expect(species.genus('en'), 'Mouse Pokémon');
  });

  test('getSpecies still succeeds when only the chain fails', () async {
    when(() => remote.fetchEvolutionChain(10))
        .thenThrow(const NetworkException());

    final species = (await repository.getSpecies(25)).valueOrNull!.data;

    expect(species.evolutionChain, isNull);
    expect(species.description('en'), isNotNull);
  });

  test('getSpecies maps a failed request to a failure', () async {
    when(() => remote.fetchSpecies(25)).thenThrow(const NotFoundException());

    expect(
      (await repository.getSpecies(25)).failureOrNull,
      const NotFoundFailure(),
    );
  });

  test('getCatalog asks for every entry and drops alternate forms', () async {
    when(() => remote.fetchPage(offset: 0, limit: any(named: 'limit')))
        .thenAnswer((_) async => PokemonListResponseDto.fromJson(listJson));

    final catalog = (await repository.getCatalog()).valueOrNull!.data;

    expect(catalog.map((p) => p.id), [1, 2]);
  });

  test('getIdsByType returns the ids of that type', () async {
    when(() => remote.fetchType('electric'))
        .thenAnswer((_) async => TypeDto.fromJson(typeJson));

    expect((await repository.getIdsByType('electric')).valueOrNull!.data, {25});
  });
}
