// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TypeDto _$TypeDtoFromJson(Map<String, dynamic> json) => _TypeDto(
  pokemon:
      (json['pokemon'] as List<dynamic>?)
          ?.map((e) => TypePokemonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$TypeDtoToJson(_TypeDto instance) => <String, dynamic>{
  'pokemon': instance.pokemon.map((e) => e.toJson()).toList(),
};

_TypePokemonDto _$TypePokemonDtoFromJson(Map<String, dynamic> json) =>
    _TypePokemonDto(
      pokemon: PokemonListItemDto.fromJson(
        json['pokemon'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$TypePokemonDtoToJson(_TypePokemonDto instance) =>
    <String, dynamic>{'pokemon': instance.pokemon.toJson()};
