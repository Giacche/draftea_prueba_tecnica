import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_species_dto.freezed.dart';
part 'pokemon_species_dto.g.dart';

@freezed
abstract class PokemonSpeciesDto with _$PokemonSpeciesDto {
  const factory({
    @Default(false) bool isLegendary,
    @Default(false) bool isMythical,
    @Default([]) List<FlavorTextDto> flavorTextEntries,
    @Default([]) List<GenusDto> genera,
    SpeciesRefDto? habitat,
    SpeciesRefDto? evolutionChain,
  }) = _PokemonSpeciesDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$PokemonSpeciesDtoFromJson(json);
}

/// `habitat` carries a name, `evolution_chain` carries a url.
@freezed
abstract class SpeciesRefDto with _$SpeciesRefDto {
  const factory({String? name, String? url}) = _SpeciesRefDto;

  factory fromJson(Map<String, dynamic> json) => _$SpeciesRefDtoFromJson(json);
}

@freezed
abstract class FlavorTextDto with _$FlavorTextDto {
  const factory({required String flavorText, required LanguageDto language}) =
      _FlavorTextDto;

  factory fromJson(Map<String, dynamic> json) => _$FlavorTextDtoFromJson(json);
}

@freezed
abstract class GenusDto with _$GenusDto {
  const factory({required String genus, required LanguageDto language}) =
      _GenusDto;

  factory fromJson(Map<String, dynamic> json) => _$GenusDtoFromJson(json);
}

@freezed
abstract class LanguageDto with _$LanguageDto {
  const factory({required String name}) = _LanguageDto;

  factory fromJson(Map<String, dynamic> json) => _$LanguageDtoFromJson(json);
}
