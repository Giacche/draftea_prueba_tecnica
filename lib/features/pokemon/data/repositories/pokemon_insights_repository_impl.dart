import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/catalog_mapper.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/species_mapper.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/cached_resource.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_insights_repository.dart';

@LazySingleton(as: PokemonInsightsRepository)
class PokemonInsightsRepositoryImpl implements PokemonInsightsRepository {
  const new(this._remote, this._cache);

  /// The API has about 1,350 entries including alternate forms; one request
  /// with a generous limit returns them all.
  static const _catalogLimit = 2000;

  final PokemonRemoteDataSource _remote;
  final CachedResource _cache;

  @override
  Future<Result<Fetched<PokemonSpecies>>> getSpecies(int id) {
    return _cache.load<PokemonSpecies>(
      key: 'species/$id',
      context: 'Pokemon - Species',
      encode: SpeciesCodec.encode,
      decode: SpeciesCodec.decode,
      fetch: () async {
        final dto = await _remote.fetchSpecies(id);
        final chainId = dto.evolutionChainId;
        // The chain is best-effort: species text is still worth showing.
        final chain = chainId == null ? null : await _chain(chainId);
        return dto.toEntity(chain: chain);
      },
    );
  }

  Future<EvolutionNode?> _chain(int id) async {
    try {
      return (await _remote.fetchEvolutionChain(id)).chain.toEntity();
    } on Object {
      return null;
    }
  }

  @override
  Future<Result<Fetched<List<PokemonSummary>>>> getCatalog() {
    return _cache.load<List<PokemonSummary>>(
      key: 'catalog',
      context: 'Pokemon - Catalog',
      encode: CatalogCodec.encode,
      decode: CatalogCodec.decode,
      fetch: () async => (await _remote.fetchPage(
        offset: 0,
        limit: _catalogLimit,
      )).toCatalog(),
    );
  }

  @override
  Future<Result<Fetched<Set<int>>>> getIdsByType(String type) {
    return _cache.load<Set<int>>(
      key: 'type/$type',
      context: 'Pokemon - Type',
      encode: CatalogCodec.encodeIds,
      decode: CatalogCodec.decodeIds,
      fetch: () async => (await _remote.fetchType(type)).toIds(),
    );
  }
}
