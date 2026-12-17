import 'package:freezed_annotation/freezed_annotation.dart';

part 'evolution_chain_dto.freezed.dart';
part 'evolution_chain_dto.g.dart';

@freezed
abstract class EvolutionChainDto with _$EvolutionChainDto {
  const factory({required ChainLinkDto chain}) = _EvolutionChainDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$EvolutionChainDtoFromJson(json);
}

@freezed
abstract class ChainLinkDto with _$ChainLinkDto {
  const factory({
    required ChainSpeciesDto species,
    @Default([]) List<EvolutionDetailDto> evolutionDetails,
    @Default([]) List<ChainLinkDto> evolvesTo,
  }) = _ChainLinkDto;

  factory fromJson(Map<String, dynamic> json) => _$ChainLinkDtoFromJson(json);
}

@freezed
abstract class ChainSpeciesDto with _$ChainSpeciesDto {
  const factory({required String name, required String url}) = _ChainSpeciesDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$ChainSpeciesDtoFromJson(json);
}

@freezed
abstract class EvolutionDetailDto with _$EvolutionDetailDto {
  const factory({int? minLevel, ItemRefDto? item}) = _EvolutionDetailDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$EvolutionDetailDtoFromJson(json);
}

@freezed
abstract class ItemRefDto with _$ItemRefDto {
  const factory({required String name}) = _ItemRefDto;

  factory fromJson(Map<String, dynamic> json) => _$ItemRefDtoFromJson(json);
}
