// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evolution_chain_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvolutionChainDto _$EvolutionChainDtoFromJson(Map<String, dynamic> json) =>
    _EvolutionChainDto(
      chain: ChainLinkDto.fromJson(json['chain'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EvolutionChainDtoToJson(_EvolutionChainDto instance) =>
    <String, dynamic>{'chain': instance.chain.toJson()};

_ChainLinkDto _$ChainLinkDtoFromJson(
  Map<String, dynamic> json,
) => _ChainLinkDto(
  species: ChainSpeciesDto.fromJson(json['species'] as Map<String, dynamic>),
  evolutionDetails:
      (json['evolution_details'] as List<dynamic>?)
          ?.map((e) => EvolutionDetailDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  evolvesTo:
      (json['evolves_to'] as List<dynamic>?)
          ?.map((e) => ChainLinkDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ChainLinkDtoToJson(_ChainLinkDto instance) =>
    <String, dynamic>{
      'species': instance.species.toJson(),
      'evolution_details': instance.evolutionDetails
          .map((e) => e.toJson())
          .toList(),
      'evolves_to': instance.evolvesTo.map((e) => e.toJson()).toList(),
    };

_ChainSpeciesDto _$ChainSpeciesDtoFromJson(Map<String, dynamic> json) =>
    _ChainSpeciesDto(name: json['name'] as String, url: json['url'] as String);

Map<String, dynamic> _$ChainSpeciesDtoToJson(_ChainSpeciesDto instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};

_EvolutionDetailDto _$EvolutionDetailDtoFromJson(Map<String, dynamic> json) =>
    _EvolutionDetailDto(
      minLevel: (json['min_level'] as num?)?.toInt(),
      item: json['item'] == null
          ? null
          : ItemRefDto.fromJson(json['item'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EvolutionDetailDtoToJson(_EvolutionDetailDto instance) =>
    <String, dynamic>{
      'min_level': instance.minLevel,
      'item': instance.item?.toJson(),
    };

_ItemRefDto _$ItemRefDtoFromJson(Map<String, dynamic> json) =>
    _ItemRefDto(name: json['name'] as String);

Map<String, dynamic> _$ItemRefDtoToJson(_ItemRefDto instance) =>
    <String, dynamic>{'name': instance.name};
