// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_species_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonSpeciesDto {

 bool get isLegendary; bool get isMythical; List<FlavorTextDto> get flavorTextEntries; List<GenusDto> get genera; SpeciesRefDto? get habitat; SpeciesRefDto? get evolutionChain;
/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonSpeciesDtoCopyWith<PokemonSpeciesDto> get copyWith => _$PokemonSpeciesDtoCopyWithImpl<PokemonSpeciesDto>(this as PokemonSpeciesDto, _$identity);

  /// Serializes this PokemonSpeciesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonSpeciesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSpeciesDto&&(identical(other.isLegendary, _this.isLegendary) || other.isLegendary == _this.isLegendary)&&(identical(other.isMythical, _this.isMythical) || other.isMythical == _this.isMythical)&&const DeepCollectionEquality().equals(other.flavorTextEntries, _this.flavorTextEntries)&&const DeepCollectionEquality().equals(other.genera, _this.genera)&&(identical(other.habitat, _this.habitat) || other.habitat == _this.habitat)&&(identical(other.evolutionChain, _this.evolutionChain) || other.evolutionChain == _this.evolutionChain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonSpeciesDto;
  return Object.hash(runtimeType,_this.isLegendary,_this.isMythical,const DeepCollectionEquality().hash(_this.flavorTextEntries),const DeepCollectionEquality().hash(_this.genera),_this.habitat,_this.evolutionChain);
}

@override
String toString() {
  final _this = this as PokemonSpeciesDto;
  return 'PokemonSpeciesDto(isLegendary: ${_this.isLegendary}, isMythical: ${_this.isMythical}, flavorTextEntries: ${_this.flavorTextEntries}, genera: ${_this.genera}, habitat: ${_this.habitat}, evolutionChain: ${_this.evolutionChain})';
}


}

/// @nodoc
abstract mixin class $PokemonSpeciesDtoCopyWith<$Res>  {
  factory $PokemonSpeciesDtoCopyWith(PokemonSpeciesDto value, $Res Function(PokemonSpeciesDto) _then) = _$PokemonSpeciesDtoCopyWithImpl;
@useResult
$Res call({
 bool isLegendary, bool isMythical, List<FlavorTextDto> flavorTextEntries, List<GenusDto> genera, SpeciesRefDto? habitat, SpeciesRefDto? evolutionChain
});


$SpeciesRefDtoCopyWith<$Res>? get habitat;$SpeciesRefDtoCopyWith<$Res>? get evolutionChain;

}
/// @nodoc
class _$PokemonSpeciesDtoCopyWithImpl<$Res>
    implements $PokemonSpeciesDtoCopyWith<$Res> {
  _$PokemonSpeciesDtoCopyWithImpl(this._self, this._then);

  final PokemonSpeciesDto _self;
  final $Res Function(PokemonSpeciesDto) _then;

/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLegendary = null,Object? isMythical = null,Object? flavorTextEntries = null,Object? genera = null,Object? habitat = freezed,Object? evolutionChain = freezed,}) {
  return _then(PokemonSpeciesDto(
isLegendary: null == isLegendary ? _self.isLegendary : isLegendary // ignore: cast_nullable_to_non_nullable
as bool,isMythical: null == isMythical ? _self.isMythical : isMythical // ignore: cast_nullable_to_non_nullable
as bool,flavorTextEntries: null == flavorTextEntries ? _self.flavorTextEntries : flavorTextEntries // ignore: cast_nullable_to_non_nullable
as List<FlavorTextDto>,genera: null == genera ? _self.genera : genera // ignore: cast_nullable_to_non_nullable
as List<GenusDto>,habitat: freezed == habitat ? _self.habitat : habitat // ignore: cast_nullable_to_non_nullable
as SpeciesRefDto?,evolutionChain: freezed == evolutionChain ? _self.evolutionChain : evolutionChain // ignore: cast_nullable_to_non_nullable
as SpeciesRefDto?,
  ));
}
/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesRefDtoCopyWith<$Res>? get habitat {
    if (_self.habitat == null) {
    return null;
  }

  return $SpeciesRefDtoCopyWith<$Res>(_self.habitat!, (value) {
    return _then(_self.copyWith(habitat: value));
  });
}/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesRefDtoCopyWith<$Res>? get evolutionChain {
    if (_self.evolutionChain == null) {
    return null;
  }

  return $SpeciesRefDtoCopyWith<$Res>(_self.evolutionChain!, (value) {
    return _then(_self.copyWith(evolutionChain: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonSpeciesDto].
extension PokemonSpeciesDtoPatterns on PokemonSpeciesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonSpeciesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonSpeciesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonSpeciesDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonSpeciesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonSpeciesDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonSpeciesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLegendary,  bool isMythical,  List<FlavorTextDto> flavorTextEntries,  List<GenusDto> genera,  SpeciesRefDto? habitat,  SpeciesRefDto? evolutionChain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonSpeciesDto() when $default != null:
return $default(_that.isLegendary,_that.isMythical,_that.flavorTextEntries,_that.genera,_that.habitat,_that.evolutionChain);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLegendary,  bool isMythical,  List<FlavorTextDto> flavorTextEntries,  List<GenusDto> genera,  SpeciesRefDto? habitat,  SpeciesRefDto? evolutionChain)  $default,) {final _that = this;
switch (_that) {
case _PokemonSpeciesDto():
return $default(_that.isLegendary,_that.isMythical,_that.flavorTextEntries,_that.genera,_that.habitat,_that.evolutionChain);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLegendary,  bool isMythical,  List<FlavorTextDto> flavorTextEntries,  List<GenusDto> genera,  SpeciesRefDto? habitat,  SpeciesRefDto? evolutionChain)?  $default,) {final _that = this;
switch (_that) {
case _PokemonSpeciesDto() when $default != null:
return $default(_that.isLegendary,_that.isMythical,_that.flavorTextEntries,_that.genera,_that.habitat,_that.evolutionChain);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonSpeciesDto implements PokemonSpeciesDto {
  const _PokemonSpeciesDto({this.isLegendary = false, this.isMythical = false,  List<FlavorTextDto> flavorTextEntries = const [],  List<GenusDto> genera = const [], this.habitat, this.evolutionChain}): _flavorTextEntries = flavorTextEntries,_genera = genera;
  factory _PokemonSpeciesDto.fromJson(Map<String, dynamic> json) => _$PokemonSpeciesDtoFromJson(json);

@override@JsonKey() final  bool isLegendary;
@override@JsonKey() final  bool isMythical;
 final  List<FlavorTextDto> _flavorTextEntries;
@override@JsonKey() List<FlavorTextDto> get flavorTextEntries {
  if (_flavorTextEntries is EqualUnmodifiableListView) return _flavorTextEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flavorTextEntries);
}

 final  List<GenusDto> _genera;
@override@JsonKey() List<GenusDto> get genera {
  if (_genera is EqualUnmodifiableListView) return _genera;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genera);
}

@override final  SpeciesRefDto? habitat;
@override final  SpeciesRefDto? evolutionChain;

/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonSpeciesDtoCopyWith<_PokemonSpeciesDto> get copyWith => __$PokemonSpeciesDtoCopyWithImpl<_PokemonSpeciesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonSpeciesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSpeciesDto&&(identical(other.isLegendary, isLegendary) || other.isLegendary == isLegendary)&&(identical(other.isMythical, isMythical) || other.isMythical == isMythical)&&const DeepCollectionEquality().equals(other.flavorTextEntries, _flavorTextEntries)&&const DeepCollectionEquality().equals(other.genera, _genera)&&(identical(other.habitat, habitat) || other.habitat == habitat)&&(identical(other.evolutionChain, evolutionChain) || other.evolutionChain == evolutionChain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isLegendary,isMythical,const DeepCollectionEquality().hash(_flavorTextEntries),const DeepCollectionEquality().hash(_genera),habitat,evolutionChain);
}

@override
String toString() {
    return 'PokemonSpeciesDto(isLegendary: $isLegendary, isMythical: $isMythical, flavorTextEntries: $flavorTextEntries, genera: $genera, habitat: $habitat, evolutionChain: $evolutionChain)';
}


}

/// @nodoc
abstract mixin class _$PokemonSpeciesDtoCopyWith<$Res> implements $PokemonSpeciesDtoCopyWith<$Res> {
  factory _$PokemonSpeciesDtoCopyWith(_PokemonSpeciesDto value, $Res Function(_PokemonSpeciesDto) _then) = __$PokemonSpeciesDtoCopyWithImpl;
@override @useResult
$Res call({
 bool isLegendary, bool isMythical, List<FlavorTextDto> flavorTextEntries, List<GenusDto> genera, SpeciesRefDto? habitat, SpeciesRefDto? evolutionChain
});


@override $SpeciesRefDtoCopyWith<$Res>? get habitat;@override $SpeciesRefDtoCopyWith<$Res>? get evolutionChain;

}
/// @nodoc
class __$PokemonSpeciesDtoCopyWithImpl<$Res>
    implements _$PokemonSpeciesDtoCopyWith<$Res> {
  __$PokemonSpeciesDtoCopyWithImpl(this._self, this._then);

  final _PokemonSpeciesDto _self;
  final $Res Function(_PokemonSpeciesDto) _then;

/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLegendary = null,Object? isMythical = null,Object? flavorTextEntries = null,Object? genera = null,Object? habitat = freezed,Object? evolutionChain = freezed,}) {
  return _then(_PokemonSpeciesDto(
isLegendary: null == isLegendary ? _self.isLegendary : isLegendary // ignore: cast_nullable_to_non_nullable
as bool,isMythical: null == isMythical ? _self.isMythical : isMythical // ignore: cast_nullable_to_non_nullable
as bool,flavorTextEntries: null == flavorTextEntries ? _self._flavorTextEntries : flavorTextEntries // ignore: cast_nullable_to_non_nullable
as List<FlavorTextDto>,genera: null == genera ? _self._genera : genera // ignore: cast_nullable_to_non_nullable
as List<GenusDto>,habitat: freezed == habitat ? _self.habitat : habitat // ignore: cast_nullable_to_non_nullable
as SpeciesRefDto?,evolutionChain: freezed == evolutionChain ? _self.evolutionChain : evolutionChain // ignore: cast_nullable_to_non_nullable
as SpeciesRefDto?,
  ));
}

/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesRefDtoCopyWith<$Res>? get habitat {
    if (_self.habitat == null) {
    return null;
  }

  return $SpeciesRefDtoCopyWith<$Res>(_self.habitat!, (value) {
    return _then(_self.copyWith(habitat: value));
  });
}/// Create a copy of PokemonSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesRefDtoCopyWith<$Res>? get evolutionChain {
    if (_self.evolutionChain == null) {
    return null;
  }

  return $SpeciesRefDtoCopyWith<$Res>(_self.evolutionChain!, (value) {
    return _then(_self.copyWith(evolutionChain: value));
  });
}
}


/// @nodoc
mixin _$SpeciesRefDto {

 String? get name; String? get url;
/// Create a copy of SpeciesRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeciesRefDtoCopyWith<SpeciesRefDto> get copyWith => _$SpeciesRefDtoCopyWithImpl<SpeciesRefDto>(this as SpeciesRefDto, _$identity);

  /// Serializes this SpeciesRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpeciesRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeciesRefDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpeciesRefDto;
  return Object.hash(runtimeType,_this.name,_this.url);
}

@override
String toString() {
  final _this = this as SpeciesRefDto;
  return 'SpeciesRefDto(name: ${_this.name}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $SpeciesRefDtoCopyWith<$Res>  {
  factory $SpeciesRefDtoCopyWith(SpeciesRefDto value, $Res Function(SpeciesRefDto) _then) = _$SpeciesRefDtoCopyWithImpl;
@useResult
$Res call({
 String? name, String? url
});




}
/// @nodoc
class _$SpeciesRefDtoCopyWithImpl<$Res>
    implements $SpeciesRefDtoCopyWith<$Res> {
  _$SpeciesRefDtoCopyWithImpl(this._self, this._then);

  final SpeciesRefDto _self;
  final $Res Function(SpeciesRefDto) _then;

/// Create a copy of SpeciesRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? url = freezed,}) {
  return _then(SpeciesRefDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeciesRefDto].
extension SpeciesRefDtoPatterns on SpeciesRefDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeciesRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeciesRefDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeciesRefDto value)  $default,){
final _that = this;
switch (_that) {
case _SpeciesRefDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeciesRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _SpeciesRefDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeciesRefDto() when $default != null:
return $default(_that.name,_that.url);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? url)  $default,) {final _that = this;
switch (_that) {
case _SpeciesRefDto():
return $default(_that.name,_that.url);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _SpeciesRefDto() when $default != null:
return $default(_that.name,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpeciesRefDto implements SpeciesRefDto {
  const _SpeciesRefDto({this.name, this.url});
  factory _SpeciesRefDto.fromJson(Map<String, dynamic> json) => _$SpeciesRefDtoFromJson(json);

@override final  String? name;
@override final  String? url;

/// Create a copy of SpeciesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeciesRefDtoCopyWith<_SpeciesRefDto> get copyWith => __$SpeciesRefDtoCopyWithImpl<_SpeciesRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpeciesRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeciesRefDto&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,url);
}

@override
String toString() {
    return 'SpeciesRefDto(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class _$SpeciesRefDtoCopyWith<$Res> implements $SpeciesRefDtoCopyWith<$Res> {
  factory _$SpeciesRefDtoCopyWith(_SpeciesRefDto value, $Res Function(_SpeciesRefDto) _then) = __$SpeciesRefDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? url
});




}
/// @nodoc
class __$SpeciesRefDtoCopyWithImpl<$Res>
    implements _$SpeciesRefDtoCopyWith<$Res> {
  __$SpeciesRefDtoCopyWithImpl(this._self, this._then);

  final _SpeciesRefDto _self;
  final $Res Function(_SpeciesRefDto) _then;

/// Create a copy of SpeciesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? url = freezed,}) {
  return _then(_SpeciesRefDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FlavorTextDto {

 String get flavorText; LanguageDto get language;
/// Create a copy of FlavorTextDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlavorTextDtoCopyWith<FlavorTextDto> get copyWith => _$FlavorTextDtoCopyWithImpl<FlavorTextDto>(this as FlavorTextDto, _$identity);

  /// Serializes this FlavorTextDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlavorTextDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlavorTextDto&&(identical(other.flavorText, _this.flavorText) || other.flavorText == _this.flavorText)&&(identical(other.language, _this.language) || other.language == _this.language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlavorTextDto;
  return Object.hash(runtimeType,_this.flavorText,_this.language);
}

@override
String toString() {
  final _this = this as FlavorTextDto;
  return 'FlavorTextDto(flavorText: ${_this.flavorText}, language: ${_this.language})';
}


}

/// @nodoc
abstract mixin class $FlavorTextDtoCopyWith<$Res>  {
  factory $FlavorTextDtoCopyWith(FlavorTextDto value, $Res Function(FlavorTextDto) _then) = _$FlavorTextDtoCopyWithImpl;
@useResult
$Res call({
 String flavorText, LanguageDto language
});


$LanguageDtoCopyWith<$Res> get language;

}
/// @nodoc
class _$FlavorTextDtoCopyWithImpl<$Res>
    implements $FlavorTextDtoCopyWith<$Res> {
  _$FlavorTextDtoCopyWithImpl(this._self, this._then);

  final FlavorTextDto _self;
  final $Res Function(FlavorTextDto) _then;

/// Create a copy of FlavorTextDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flavorText = null,Object? language = null,}) {
  return _then(FlavorTextDto(
flavorText: null == flavorText ? _self.flavorText : flavorText // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as LanguageDto,
  ));
}
/// Create a copy of FlavorTextDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LanguageDtoCopyWith<$Res> get language {
  
  return $LanguageDtoCopyWith<$Res>(_self.language, (value) {
    return _then(_self.copyWith(language: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlavorTextDto].
extension FlavorTextDtoPatterns on FlavorTextDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlavorTextDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlavorTextDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlavorTextDto value)  $default,){
final _that = this;
switch (_that) {
case _FlavorTextDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlavorTextDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlavorTextDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flavorText,  LanguageDto language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlavorTextDto() when $default != null:
return $default(_that.flavorText,_that.language);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flavorText,  LanguageDto language)  $default,) {final _that = this;
switch (_that) {
case _FlavorTextDto():
return $default(_that.flavorText,_that.language);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flavorText,  LanguageDto language)?  $default,) {final _that = this;
switch (_that) {
case _FlavorTextDto() when $default != null:
return $default(_that.flavorText,_that.language);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlavorTextDto implements FlavorTextDto {
  const _FlavorTextDto({required this.flavorText, required this.language});
  factory _FlavorTextDto.fromJson(Map<String, dynamic> json) => _$FlavorTextDtoFromJson(json);

@override final  String flavorText;
@override final  LanguageDto language;

/// Create a copy of FlavorTextDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlavorTextDtoCopyWith<_FlavorTextDto> get copyWith => __$FlavorTextDtoCopyWithImpl<_FlavorTextDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlavorTextDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlavorTextDto&&(identical(other.flavorText, flavorText) || other.flavorText == flavorText)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,flavorText,language);
}

@override
String toString() {
    return 'FlavorTextDto(flavorText: $flavorText, language: $language)';
}


}

/// @nodoc
abstract mixin class _$FlavorTextDtoCopyWith<$Res> implements $FlavorTextDtoCopyWith<$Res> {
  factory _$FlavorTextDtoCopyWith(_FlavorTextDto value, $Res Function(_FlavorTextDto) _then) = __$FlavorTextDtoCopyWithImpl;
@override @useResult
$Res call({
 String flavorText, LanguageDto language
});


@override $LanguageDtoCopyWith<$Res> get language;

}
/// @nodoc
class __$FlavorTextDtoCopyWithImpl<$Res>
    implements _$FlavorTextDtoCopyWith<$Res> {
  __$FlavorTextDtoCopyWithImpl(this._self, this._then);

  final _FlavorTextDto _self;
  final $Res Function(_FlavorTextDto) _then;

/// Create a copy of FlavorTextDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flavorText = null,Object? language = null,}) {
  return _then(_FlavorTextDto(
flavorText: null == flavorText ? _self.flavorText : flavorText // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as LanguageDto,
  ));
}

/// Create a copy of FlavorTextDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LanguageDtoCopyWith<$Res> get language {
  
  return $LanguageDtoCopyWith<$Res>(_self.language, (value) {
    return _then(_self.copyWith(language: value));
  });
}
}


/// @nodoc
mixin _$GenusDto {

 String get genus; LanguageDto get language;
/// Create a copy of GenusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenusDtoCopyWith<GenusDto> get copyWith => _$GenusDtoCopyWithImpl<GenusDto>(this as GenusDto, _$identity);

  /// Serializes this GenusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GenusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenusDto&&(identical(other.genus, _this.genus) || other.genus == _this.genus)&&(identical(other.language, _this.language) || other.language == _this.language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GenusDto;
  return Object.hash(runtimeType,_this.genus,_this.language);
}

@override
String toString() {
  final _this = this as GenusDto;
  return 'GenusDto(genus: ${_this.genus}, language: ${_this.language})';
}


}

/// @nodoc
abstract mixin class $GenusDtoCopyWith<$Res>  {
  factory $GenusDtoCopyWith(GenusDto value, $Res Function(GenusDto) _then) = _$GenusDtoCopyWithImpl;
@useResult
$Res call({
 String genus, LanguageDto language
});


$LanguageDtoCopyWith<$Res> get language;

}
/// @nodoc
class _$GenusDtoCopyWithImpl<$Res>
    implements $GenusDtoCopyWith<$Res> {
  _$GenusDtoCopyWithImpl(this._self, this._then);

  final GenusDto _self;
  final $Res Function(GenusDto) _then;

/// Create a copy of GenusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genus = null,Object? language = null,}) {
  return _then(GenusDto(
genus: null == genus ? _self.genus : genus // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as LanguageDto,
  ));
}
/// Create a copy of GenusDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LanguageDtoCopyWith<$Res> get language {
  
  return $LanguageDtoCopyWith<$Res>(_self.language, (value) {
    return _then(_self.copyWith(language: value));
  });
}
}


/// Adds pattern-matching-related methods to [GenusDto].
extension GenusDtoPatterns on GenusDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenusDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenusDto value)  $default,){
final _that = this;
switch (_that) {
case _GenusDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenusDto value)?  $default,){
final _that = this;
switch (_that) {
case _GenusDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String genus,  LanguageDto language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenusDto() when $default != null:
return $default(_that.genus,_that.language);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String genus,  LanguageDto language)  $default,) {final _that = this;
switch (_that) {
case _GenusDto():
return $default(_that.genus,_that.language);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String genus,  LanguageDto language)?  $default,) {final _that = this;
switch (_that) {
case _GenusDto() when $default != null:
return $default(_that.genus,_that.language);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GenusDto implements GenusDto {
  const _GenusDto({required this.genus, required this.language});
  factory _GenusDto.fromJson(Map<String, dynamic> json) => _$GenusDtoFromJson(json);

@override final  String genus;
@override final  LanguageDto language;

/// Create a copy of GenusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenusDtoCopyWith<_GenusDto> get copyWith => __$GenusDtoCopyWithImpl<_GenusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenusDto&&(identical(other.genus, genus) || other.genus == genus)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,genus,language);
}

@override
String toString() {
    return 'GenusDto(genus: $genus, language: $language)';
}


}

/// @nodoc
abstract mixin class _$GenusDtoCopyWith<$Res> implements $GenusDtoCopyWith<$Res> {
  factory _$GenusDtoCopyWith(_GenusDto value, $Res Function(_GenusDto) _then) = __$GenusDtoCopyWithImpl;
@override @useResult
$Res call({
 String genus, LanguageDto language
});


@override $LanguageDtoCopyWith<$Res> get language;

}
/// @nodoc
class __$GenusDtoCopyWithImpl<$Res>
    implements _$GenusDtoCopyWith<$Res> {
  __$GenusDtoCopyWithImpl(this._self, this._then);

  final _GenusDto _self;
  final $Res Function(_GenusDto) _then;

/// Create a copy of GenusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genus = null,Object? language = null,}) {
  return _then(_GenusDto(
genus: null == genus ? _self.genus : genus // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as LanguageDto,
  ));
}

/// Create a copy of GenusDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LanguageDtoCopyWith<$Res> get language {
  
  return $LanguageDtoCopyWith<$Res>(_self.language, (value) {
    return _then(_self.copyWith(language: value));
  });
}
}


/// @nodoc
mixin _$LanguageDto {

 String get name;
/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageDtoCopyWith<LanguageDto> get copyWith => _$LanguageDtoCopyWithImpl<LanguageDto>(this as LanguageDto, _$identity);

  /// Serializes this LanguageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LanguageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LanguageDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as LanguageDto;
  return 'LanguageDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $LanguageDtoCopyWith<$Res>  {
  factory $LanguageDtoCopyWith(LanguageDto value, $Res Function(LanguageDto) _then) = _$LanguageDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$LanguageDtoCopyWithImpl<$Res>
    implements $LanguageDtoCopyWith<$Res> {
  _$LanguageDtoCopyWithImpl(this._self, this._then);

  final LanguageDto _self;
  final $Res Function(LanguageDto) _then;

/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(LanguageDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageDto].
extension LanguageDtoPatterns on LanguageDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageDto value)  $default,){
final _that = this;
switch (_that) {
case _LanguageDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageDto value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _LanguageDto():
return $default(_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LanguageDto implements LanguageDto {
  const _LanguageDto({required this.name});
  factory _LanguageDto.fromJson(Map<String, dynamic> json) => _$LanguageDtoFromJson(json);

@override final  String name;

/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageDtoCopyWith<_LanguageDto> get copyWith => __$LanguageDtoCopyWithImpl<_LanguageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'LanguageDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$LanguageDtoCopyWith<$Res> implements $LanguageDtoCopyWith<$Res> {
  factory _$LanguageDtoCopyWith(_LanguageDto value, $Res Function(_LanguageDto) _then) = __$LanguageDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$LanguageDtoCopyWithImpl<$Res>
    implements _$LanguageDtoCopyWith<$Res> {
  __$LanguageDtoCopyWithImpl(this._self, this._then);

  final _LanguageDto _self;
  final $Res Function(_LanguageDto) _then;

/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_LanguageDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
