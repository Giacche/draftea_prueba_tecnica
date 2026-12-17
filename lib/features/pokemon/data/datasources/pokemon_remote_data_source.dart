import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/network/dio_guard.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/evolution_chain_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_detail_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_species_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/type_dto.dart';

/// Throws only `AppException` subtypes.
abstract interface class PokemonRemoteDataSource {
  Future<PokemonListResponseDto> fetchPage({
    required int offset,
    required int limit,
  });

  Future<PokemonDetailDto> fetchDetail(int id);

  Future<PokemonSpeciesDto> fetchSpecies(int id);

  Future<EvolutionChainDto> fetchEvolutionChain(int id);

  Future<TypeDto> fetchType(String type);
}

@LazySingleton(as: PokemonRemoteDataSource)
class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  const new(this._dio);

  final Dio _dio;

  @override
  Future<PokemonListResponseDto> fetchPage({
    required int offset,
    required int limit,
  }) {
    return guardDio(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/pokemon',
        queryParameters: {'limit': limit, 'offset': offset},
      );
      return PokemonListResponseDto.fromJson(response.data!);
    });
  }

  @override
  Future<PokemonDetailDto> fetchDetail(int id) {
    return guardDio(() async {
      final response = await _dio.get<Map<String, dynamic>>('/pokemon/$id/');
      return PokemonDetailDto.fromJson(response.data!);
    });
  }

  @override
  Future<PokemonSpeciesDto> fetchSpecies(int id) {
    return guardDio(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/pokemon-species/$id/',
      );
      return PokemonSpeciesDto.fromJson(response.data!);
    });
  }

  @override
  Future<EvolutionChainDto> fetchEvolutionChain(int id) {
    return guardDio(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/evolution-chain/$id/',
      );
      return EvolutionChainDto.fromJson(response.data!);
    });
  }

  @override
  Future<TypeDto> fetchType(String type) {
    return guardDio(() async {
      final response = await _dio.get<Map<String, dynamic>>('/type/$type/');
      return TypeDto.fromJson(response.data!);
    });
  }
}
