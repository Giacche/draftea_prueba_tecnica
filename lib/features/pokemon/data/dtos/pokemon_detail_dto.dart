import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_detail_dto.freezed.dart';
part 'pokemon_detail_dto.g.dart';

@freezed
abstract class PokemonDetailDto with _$PokemonDetailDto {
  const factory({
    required int id,
    required String name,
    required int height,
    required int weight,
    required List<TypeSlotDto> types,
    required List<StatSlotDto> stats,
    required List<AbilitySlotDto> abilities,
    required SpritesDto sprites,
  }) = _PokemonDetailDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailDtoFromJson(json);
}

@freezed
abstract class NamedResourceDto with _$NamedResourceDto {
  const factory({required String name}) = _NamedResourceDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$NamedResourceDtoFromJson(json);
}

@freezed
abstract class TypeSlotDto with _$TypeSlotDto {
  const factory({required int slot, required NamedResourceDto type}) =
      _TypeSlotDto;

  factory fromJson(Map<String, dynamic> json) => _$TypeSlotDtoFromJson(json);
}

@freezed
abstract class StatSlotDto with _$StatSlotDto {
  const factory({required int baseStat, required NamedResourceDto stat}) =
      _StatSlotDto;

  factory fromJson(Map<String, dynamic> json) => _$StatSlotDtoFromJson(json);
}

@freezed
abstract class AbilitySlotDto with _$AbilitySlotDto {
  const factory({
    required NamedResourceDto ability,
    @Default(false) bool isHidden,
  }) = _AbilitySlotDto;

  factory fromJson(Map<String, dynamic> json) => _$AbilitySlotDtoFromJson(json);
}

@freezed
abstract class SpritesDto with _$SpritesDto {
  const factory({String? frontDefault, OtherSpritesDto? other}) = _SpritesDto;

  factory fromJson(Map<String, dynamic> json) => _$SpritesDtoFromJson(json);
}

@freezed
abstract class OtherSpritesDto with _$OtherSpritesDto {
  const factory({
    @JsonKey(name: 'official-artwork') ArtworkDto? officialArtwork,
  }) = _OtherSpritesDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$OtherSpritesDtoFromJson(json);
}

@freezed
abstract class ArtworkDto with _$ArtworkDto {
  const factory({String? frontDefault}) = _ArtworkDto;

  factory fromJson(Map<String, dynamic> json) => _$ArtworkDtoFromJson(json);
}
