import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';

part 'type_dto.freezed.dart';
part 'type_dto.g.dart';

@freezed
abstract class TypeDto with _$TypeDto {
  const factory({@Default([]) List<TypePokemonDto> pokemon}) = _TypeDto;

  factory fromJson(Map<String, dynamic> json) => _$TypeDtoFromJson(json);
}

@freezed
abstract class TypePokemonDto with _$TypePokemonDto {
  const factory({required PokemonListItemDto pokemon}) = _TypePokemonDto;

  factory fromJson(Map<String, dynamic> json) => _$TypePokemonDtoFromJson(json);
}
