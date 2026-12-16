// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonListResponseDto _$PokemonListResponseDtoFromJson(
  Map<String, dynamic> json,
) => _PokemonListResponseDto(
  count: (json['count'] as num).toInt(),
  results: (json['results'] as List<dynamic>)
      .map((e) => PokemonListItemDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  next: json['next'] as String?,
);

Map<String, dynamic> _$PokemonListResponseDtoToJson(
  _PokemonListResponseDto instance,
) => <String, dynamic>{
  'count': instance.count,
  'results': instance.results.map((e) => e.toJson()).toList(),
  'next': instance.next,
};

_PokemonListItemDto _$PokemonListItemDtoFromJson(Map<String, dynamic> json) =>
    _PokemonListItemDto(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$PokemonListItemDtoToJson(_PokemonListItemDto instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};
