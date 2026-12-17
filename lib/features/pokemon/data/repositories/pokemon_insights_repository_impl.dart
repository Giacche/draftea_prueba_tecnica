import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/species_mapper.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/type_mapper.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/cached_resource.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_insights_repository.dart';

@LazySingleton(as: PokemonInsightsRepository)
class PokemonInsightsRepositoryImpl implements PokemonInsightsRepository {
  const new(this._remote, this._cache);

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
  Future<Result<Fetched<Set<int>>>> getIdsByType(String type) {
    return _cache.load<Set<int>>(
      key: 'type/$type',
      context: 'Pokemon - Type',
      encode: TypeIdsCodec.encode,
      decode: TypeIdsCodec.decode,
      fetch: () async => (await _remote.fetchType(type)).toIds(),
    );
  }
}
