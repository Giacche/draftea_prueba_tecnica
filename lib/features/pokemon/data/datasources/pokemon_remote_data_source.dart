import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/network/dio_guard.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_detail_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';

/// Throws only `AppException` subtypes.
abstract interface class PokemonRemoteDataSource {
  Future<PokemonListResponseDto> fetchPage({
    required int offset,
    required int limit,
  });

  Future<PokemonDetailDto> fetchDetail(int id);
}

@LazySingleton(as: PokemonRemoteDataSource)
class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  const PokemonRemoteDataSourceImpl(this._dio);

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
}
