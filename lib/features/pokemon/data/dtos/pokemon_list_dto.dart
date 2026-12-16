import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_list_dto.freezed.dart';
part 'pokemon_list_dto.g.dart';

@freezed
abstract class PokemonListResponseDto with _$PokemonListResponseDto {
  const factory PokemonListResponseDto({
    required int count,
    required List<PokemonListItemDto> results,
    String? next,
  }) = _PokemonListResponseDto;

  factory PokemonListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonListResponseDtoFromJson(json);
}

@freezed
abstract class PokemonListItemDto with _$PokemonListItemDto {
  const factory PokemonListItemDto({
    required String name,
    required String url,
  }) = _PokemonListItemDto;

  factory PokemonListItemDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonListItemDtoFromJson(json);
}
