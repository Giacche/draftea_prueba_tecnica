// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonDetailDto _$PokemonDetailDtoFromJson(Map<String, dynamic> json) =>
    _PokemonDetailDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      height: (json['height'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      types: (json['types'] as List<dynamic>)
          .map((e) => TypeSlotDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      stats: (json['stats'] as List<dynamic>)
          .map((e) => StatSlotDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      abilities: (json['abilities'] as List<dynamic>)
          .map((e) => AbilitySlotDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      sprites: SpritesDto.fromJson(json['sprites'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonDetailDtoToJson(_PokemonDetailDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'height': instance.height,
      'weight': instance.weight,
      'types': instance.types.map((e) => e.toJson()).toList(),
      'stats': instance.stats.map((e) => e.toJson()).toList(),
      'abilities': instance.abilities.map((e) => e.toJson()).toList(),
      'sprites': instance.sprites.toJson(),
    };

_NamedResourceDto _$NamedResourceDtoFromJson(Map<String, dynamic> json) =>
    _NamedResourceDto(name: json['name'] as String);

Map<String, dynamic> _$NamedResourceDtoToJson(_NamedResourceDto instance) =>
    <String, dynamic>{'name': instance.name};

_TypeSlotDto _$TypeSlotDtoFromJson(Map<String, dynamic> json) => _TypeSlotDto(
  slot: (json['slot'] as num).toInt(),
  type: NamedResourceDto.fromJson(json['type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TypeSlotDtoToJson(_TypeSlotDto instance) =>
    <String, dynamic>{'slot': instance.slot, 'type': instance.type.toJson()};

_StatSlotDto _$StatSlotDtoFromJson(Map<String, dynamic> json) => _StatSlotDto(
  baseStat: (json['base_stat'] as num).toInt(),
  stat: NamedResourceDto.fromJson(json['stat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StatSlotDtoToJson(_StatSlotDto instance) =>
    <String, dynamic>{
      'base_stat': instance.baseStat,
      'stat': instance.stat.toJson(),
    };

_AbilitySlotDto _$AbilitySlotDtoFromJson(Map<String, dynamic> json) =>
    _AbilitySlotDto(
      ability: NamedResourceDto.fromJson(
        json['ability'] as Map<String, dynamic>,
      ),
      isHidden: json['is_hidden'] as bool? ?? false,
    );

Map<String, dynamic> _$AbilitySlotDtoToJson(_AbilitySlotDto instance) =>
    <String, dynamic>{
      'ability': instance.ability.toJson(),
      'is_hidden': instance.isHidden,
    };

_SpritesDto _$SpritesDtoFromJson(Map<String, dynamic> json) => _SpritesDto(
  frontDefault: json['front_default'] as String?,
  other: json['other'] == null
      ? null
      : OtherSpritesDto.fromJson(json['other'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SpritesDtoToJson(_SpritesDto instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'other': instance.other?.toJson(),
    };

_OtherSpritesDto _$OtherSpritesDtoFromJson(Map<String, dynamic> json) =>
    _OtherSpritesDto(
      officialArtwork: json['official-artwork'] == null
          ? null
          : ArtworkDto.fromJson(
              json['official-artwork'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$OtherSpritesDtoToJson(_OtherSpritesDto instance) =>
    <String, dynamic>{'official-artwork': instance.officialArtwork?.toJson()};

_ArtworkDto _$ArtworkDtoFromJson(Map<String, dynamic> json) =>
    _ArtworkDto(frontDefault: json['front_default'] as String?);

Map<String, dynamic> _$ArtworkDtoToJson(_ArtworkDto instance) =>
    <String, dynamic>{'front_default': instance.frontDefault};
