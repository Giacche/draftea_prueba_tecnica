import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_list_dto.freezed.dart';
part 'pokemon_list_dto.g.dart';

@freezed
abstract class PokemonListResponseDto with _$PokemonListResponseDto {
  const factory({
    required int count,
    required List<PokemonListItemDto> results,
    String? next,
  }) = _PokemonListResponseDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$PokemonListResponseDtoFromJson(json);
}

@freezed
abstract class PokemonListItemDto with _$PokemonListItemDto {
  const factory({required String name, required String url}) =
      _PokemonListItemDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$PokemonListItemDtoFromJson(json);
}
