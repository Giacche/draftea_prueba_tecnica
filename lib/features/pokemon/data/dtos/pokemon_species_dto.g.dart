// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_species_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonSpeciesDto _$PokemonSpeciesDtoFromJson(Map<String, dynamic> json) =>
    _PokemonSpeciesDto(
      isLegendary: json['is_legendary'] as bool? ?? false,
      isMythical: json['is_mythical'] as bool? ?? false,
      flavorTextEntries:
          (json['flavor_text_entries'] as List<dynamic>?)
              ?.map((e) => FlavorTextDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      genera:
          (json['genera'] as List<dynamic>?)
              ?.map((e) => GenusDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      habitat: json['habitat'] == null
          ? null
          : SpeciesRefDto.fromJson(json['habitat'] as Map<String, dynamic>),
      evolutionChain: json['evolution_chain'] == null
          ? null
          : SpeciesRefDto.fromJson(
              json['evolution_chain'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PokemonSpeciesDtoToJson(_PokemonSpeciesDto instance) =>
    <String, dynamic>{
      'is_legendary': instance.isLegendary,
      'is_mythical': instance.isMythical,
      'flavor_text_entries': instance.flavorTextEntries
          .map((e) => e.toJson())
          .toList(),
      'genera': instance.genera.map((e) => e.toJson()).toList(),
      'habitat': instance.habitat?.toJson(),
      'evolution_chain': instance.evolutionChain?.toJson(),
    };

_SpeciesRefDto _$SpeciesRefDtoFromJson(Map<String, dynamic> json) =>
    _SpeciesRefDto(name: json['name'] as String?, url: json['url'] as String?);

Map<String, dynamic> _$SpeciesRefDtoToJson(_SpeciesRefDto instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};

_FlavorTextDto _$FlavorTextDtoFromJson(Map<String, dynamic> json) =>
    _FlavorTextDto(
      flavorText: json['flavor_text'] as String,
      language: LanguageDto.fromJson(json['language'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FlavorTextDtoToJson(_FlavorTextDto instance) =>
    <String, dynamic>{
      'flavor_text': instance.flavorText,
      'language': instance.language.toJson(),
    };

_GenusDto _$GenusDtoFromJson(Map<String, dynamic> json) => _GenusDto(
  genus: json['genus'] as String,
  language: LanguageDto.fromJson(json['language'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GenusDtoToJson(_GenusDto instance) => <String, dynamic>{
  'genus': instance.genus,
  'language': instance.language.toJson(),
};

_LanguageDto _$LanguageDtoFromJson(Map<String, dynamic> json) =>
    _LanguageDto(name: json['name'] as String);

Map<String, dynamic> _$LanguageDtoToJson(_LanguageDto instance) =>
    <String, dynamic>{'name': instance.name};
