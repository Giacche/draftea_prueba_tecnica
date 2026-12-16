import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_detail_dto.freezed.dart';
part 'pokemon_detail_dto.g.dart';

@freezed
abstract class PokemonDetailDto with _$PokemonDetailDto {
  const factory PokemonDetailDto({
    required int id,
    required String name,
    required int height,
    required int weight,
    required List<TypeSlotDto> types,
    required List<StatSlotDto> stats,
    required List<AbilitySlotDto> abilities,
    required SpritesDto sprites,
  }) = _PokemonDetailDto;

  factory PokemonDetailDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailDtoFromJson(json);
}

@freezed
abstract class NamedResourceDto with _$NamedResourceDto {
  const factory NamedResourceDto({required String name}) = _NamedResourceDto;

  factory NamedResourceDto.fromJson(Map<String, dynamic> json) =>
      _$NamedResourceDtoFromJson(json);
}

@freezed
abstract class TypeSlotDto with _$TypeSlotDto {
  const factory TypeSlotDto({
    required int slot,
    required NamedResourceDto type,
  }) = _TypeSlotDto;

  factory TypeSlotDto.fromJson(Map<String, dynamic> json) =>
      _$TypeSlotDtoFromJson(json);
}

@freezed
abstract class StatSlotDto with _$StatSlotDto {
  const factory StatSlotDto({
    required int baseStat,
    required NamedResourceDto stat,
  }) = _StatSlotDto;

  factory StatSlotDto.fromJson(Map<String, dynamic> json) =>
      _$StatSlotDtoFromJson(json);
}

@freezed
abstract class AbilitySlotDto with _$AbilitySlotDto {
  const factory AbilitySlotDto({
    required NamedResourceDto ability,
    @Default(false) bool isHidden,
  }) = _AbilitySlotDto;

  factory AbilitySlotDto.fromJson(Map<String, dynamic> json) =>
      _$AbilitySlotDtoFromJson(json);
}

@freezed
abstract class SpritesDto with _$SpritesDto {
  const factory SpritesDto({
    String? frontDefault,
    OtherSpritesDto? other,
  }) = _SpritesDto;

  factory SpritesDto.fromJson(Map<String, dynamic> json) =>
      _$SpritesDtoFromJson(json);
}

@freezed
abstract class OtherSpritesDto with _$OtherSpritesDto {
  const factory OtherSpritesDto({
    @JsonKey(name: 'official-artwork') ArtworkDto? officialArtwork,
  }) = _OtherSpritesDto;

  factory OtherSpritesDto.fromJson(Map<String, dynamic> json) =>
      _$OtherSpritesDtoFromJson(json);
}

@freezed
abstract class ArtworkDto with _$ArtworkDto {
  const factory ArtworkDto({String? frontDefault}) = _ArtworkDto;

  factory ArtworkDto.fromJson(Map<String, dynamic> json) =>
      _$ArtworkDtoFromJson(json);
}
