// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evolution_chain_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EvolutionChainDto {

 ChainLinkDto get chain;
/// Create a copy of EvolutionChainDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolutionChainDtoCopyWith<EvolutionChainDto> get copyWith => _$EvolutionChainDtoCopyWithImpl<EvolutionChainDto>(this as EvolutionChainDto, _$identity);

  /// Serializes this EvolutionChainDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvolutionChainDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvolutionChainDto&&(identical(other.chain, _this.chain) || other.chain == _this.chain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvolutionChainDto;
  return Object.hash(runtimeType,_this.chain);
}

@override
String toString() {
  final _this = this as EvolutionChainDto;
  return 'EvolutionChainDto(chain: ${_this.chain})';
}


}

/// @nodoc
abstract mixin class $EvolutionChainDtoCopyWith<$Res>  {
  factory $EvolutionChainDtoCopyWith(EvolutionChainDto value, $Res Function(EvolutionChainDto) _then) = _$EvolutionChainDtoCopyWithImpl;
@useResult
$Res call({
 ChainLinkDto chain
});


$ChainLinkDtoCopyWith<$Res> get chain;

}
/// @nodoc
class _$EvolutionChainDtoCopyWithImpl<$Res>
    implements $EvolutionChainDtoCopyWith<$Res> {
  _$EvolutionChainDtoCopyWithImpl(this._self, this._then);

  final EvolutionChainDto _self;
  final $Res Function(EvolutionChainDto) _then;

/// Create a copy of EvolutionChainDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chain = null,}) {
  return _then(EvolutionChainDto(
chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as ChainLinkDto,
  ));
}
/// Create a copy of EvolutionChainDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChainLinkDtoCopyWith<$Res> get chain {
  
  return $ChainLinkDtoCopyWith<$Res>(_self.chain, (value) {
    return _then(_self.copyWith(chain: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvolutionChainDto].
extension EvolutionChainDtoPatterns on EvolutionChainDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvolutionChainDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvolutionChainDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvolutionChainDto value)  $default,){
final _that = this;
switch (_that) {
case _EvolutionChainDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvolutionChainDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvolutionChainDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChainLinkDto chain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvolutionChainDto() when $default != null:
return $default(_that.chain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChainLinkDto chain)  $default,) {final _that = this;
switch (_that) {
case _EvolutionChainDto():
return $default(_that.chain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChainLinkDto chain)?  $default,) {final _that = this;
switch (_that) {
case _EvolutionChainDto() when $default != null:
return $default(_that.chain);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvolutionChainDto implements EvolutionChainDto {
  const _EvolutionChainDto({required this.chain});
  factory _EvolutionChainDto.fromJson(Map<String, dynamic> json) => _$EvolutionChainDtoFromJson(json);

@override final  ChainLinkDto chain;

/// Create a copy of EvolutionChainDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolutionChainDtoCopyWith<_EvolutionChainDto> get copyWith => __$EvolutionChainDtoCopyWithImpl<_EvolutionChainDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolutionChainDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvolutionChainDto&&(identical(other.chain, chain) || other.chain == chain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chain);
}

@override
String toString() {
    return 'EvolutionChainDto(chain: $chain)';
}


}

/// @nodoc
abstract mixin class _$EvolutionChainDtoCopyWith<$Res> implements $EvolutionChainDtoCopyWith<$Res> {
  factory _$EvolutionChainDtoCopyWith(_EvolutionChainDto value, $Res Function(_EvolutionChainDto) _then) = __$EvolutionChainDtoCopyWithImpl;
@override @useResult
$Res call({
 ChainLinkDto chain
});


@override $ChainLinkDtoCopyWith<$Res> get chain;

}
/// @nodoc
class __$EvolutionChainDtoCopyWithImpl<$Res>
    implements _$EvolutionChainDtoCopyWith<$Res> {
  __$EvolutionChainDtoCopyWithImpl(this._self, this._then);

  final _EvolutionChainDto _self;
  final $Res Function(_EvolutionChainDto) _then;

/// Create a copy of EvolutionChainDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chain = null,}) {
  return _then(_EvolutionChainDto(
chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as ChainLinkDto,
  ));
}

/// Create a copy of EvolutionChainDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChainLinkDtoCopyWith<$Res> get chain {
  
  return $ChainLinkDtoCopyWith<$Res>(_self.chain, (value) {
    return _then(_self.copyWith(chain: value));
  });
}
}


/// @nodoc
mixin _$ChainLinkDto {

 ChainSpeciesDto get species; List<EvolutionDetailDto> get evolutionDetails; List<ChainLinkDto> get evolvesTo;
/// Create a copy of ChainLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChainLinkDtoCopyWith<ChainLinkDto> get copyWith => _$ChainLinkDtoCopyWithImpl<ChainLinkDto>(this as ChainLinkDto, _$identity);

  /// Serializes this ChainLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChainLinkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChainLinkDto&&(identical(other.species, _this.species) || other.species == _this.species)&&const DeepCollectionEquality().equals(other.evolutionDetails, _this.evolutionDetails)&&const DeepCollectionEquality().equals(other.evolvesTo, _this.evolvesTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChainLinkDto;
  return Object.hash(runtimeType,_this.species,const DeepCollectionEquality().hash(_this.evolutionDetails),const DeepCollectionEquality().hash(_this.evolvesTo));
}

@override
String toString() {
  final _this = this as ChainLinkDto;
  return 'ChainLinkDto(species: ${_this.species}, evolutionDetails: ${_this.evolutionDetails}, evolvesTo: ${_this.evolvesTo})';
}


}

/// @nodoc
abstract mixin class $ChainLinkDtoCopyWith<$Res>  {
  factory $ChainLinkDtoCopyWith(ChainLinkDto value, $Res Function(ChainLinkDto) _then) = _$ChainLinkDtoCopyWithImpl;
@useResult
$Res call({
 ChainSpeciesDto species, List<EvolutionDetailDto> evolutionDetails, List<ChainLinkDto> evolvesTo
});


$ChainSpeciesDtoCopyWith<$Res> get species;

}
/// @nodoc
class _$ChainLinkDtoCopyWithImpl<$Res>
    implements $ChainLinkDtoCopyWith<$Res> {
  _$ChainLinkDtoCopyWithImpl(this._self, this._then);

  final ChainLinkDto _self;
  final $Res Function(ChainLinkDto) _then;

/// Create a copy of ChainLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? species = null,Object? evolutionDetails = null,Object? evolvesTo = null,}) {
  return _then(ChainLinkDto(
species: null == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as ChainSpeciesDto,evolutionDetails: null == evolutionDetails ? _self.evolutionDetails : evolutionDetails // ignore: cast_nullable_to_non_nullable
as List<EvolutionDetailDto>,evolvesTo: null == evolvesTo ? _self.evolvesTo : evolvesTo // ignore: cast_nullable_to_non_nullable
as List<ChainLinkDto>,
  ));
}
/// Create a copy of ChainLinkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChainSpeciesDtoCopyWith<$Res> get species {
  
  return $ChainSpeciesDtoCopyWith<$Res>(_self.species, (value) {
    return _then(_self.copyWith(species: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChainLinkDto].
extension ChainLinkDtoPatterns on ChainLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChainLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChainLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChainLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _ChainLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChainLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChainLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChainSpeciesDto species,  List<EvolutionDetailDto> evolutionDetails,  List<ChainLinkDto> evolvesTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChainLinkDto() when $default != null:
return $default(_that.species,_that.evolutionDetails,_that.evolvesTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChainSpeciesDto species,  List<EvolutionDetailDto> evolutionDetails,  List<ChainLinkDto> evolvesTo)  $default,) {final _that = this;
switch (_that) {
case _ChainLinkDto():
return $default(_that.species,_that.evolutionDetails,_that.evolvesTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChainSpeciesDto species,  List<EvolutionDetailDto> evolutionDetails,  List<ChainLinkDto> evolvesTo)?  $default,) {final _that = this;
switch (_that) {
case _ChainLinkDto() when $default != null:
return $default(_that.species,_that.evolutionDetails,_that.evolvesTo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChainLinkDto implements ChainLinkDto {
  const _ChainLinkDto({required this.species,  List<EvolutionDetailDto> evolutionDetails = const [],  List<ChainLinkDto> evolvesTo = const []}): _evolutionDetails = evolutionDetails,_evolvesTo = evolvesTo;
  factory _ChainLinkDto.fromJson(Map<String, dynamic> json) => _$ChainLinkDtoFromJson(json);

@override final  ChainSpeciesDto species;
 final  List<EvolutionDetailDto> _evolutionDetails;
@override@JsonKey() List<EvolutionDetailDto> get evolutionDetails {
  if (_evolutionDetails is EqualUnmodifiableListView) return _evolutionDetails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evolutionDetails);
}

 final  List<ChainLinkDto> _evolvesTo;
@override@JsonKey() List<ChainLinkDto> get evolvesTo {
  if (_evolvesTo is EqualUnmodifiableListView) return _evolvesTo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evolvesTo);
}


/// Create a copy of ChainLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChainLinkDtoCopyWith<_ChainLinkDto> get copyWith => __$ChainLinkDtoCopyWithImpl<_ChainLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChainLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChainLinkDto&&(identical(other.species, species) || other.species == species)&&const DeepCollectionEquality().equals(other.evolutionDetails, _evolutionDetails)&&const DeepCollectionEquality().equals(other.evolvesTo, _evolvesTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,species,const DeepCollectionEquality().hash(_evolutionDetails),const DeepCollectionEquality().hash(_evolvesTo));
}

@override
String toString() {
    return 'ChainLinkDto(species: $species, evolutionDetails: $evolutionDetails, evolvesTo: $evolvesTo)';
}


}

/// @nodoc
abstract mixin class _$ChainLinkDtoCopyWith<$Res> implements $ChainLinkDtoCopyWith<$Res> {
  factory _$ChainLinkDtoCopyWith(_ChainLinkDto value, $Res Function(_ChainLinkDto) _then) = __$ChainLinkDtoCopyWithImpl;
@override @useResult
$Res call({
 ChainSpeciesDto species, List<EvolutionDetailDto> evolutionDetails, List<ChainLinkDto> evolvesTo
});


@override $ChainSpeciesDtoCopyWith<$Res> get species;

}
/// @nodoc
class __$ChainLinkDtoCopyWithImpl<$Res>
    implements _$ChainLinkDtoCopyWith<$Res> {
  __$ChainLinkDtoCopyWithImpl(this._self, this._then);

  final _ChainLinkDto _self;
  final $Res Function(_ChainLinkDto) _then;

/// Create a copy of ChainLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? species = null,Object? evolutionDetails = null,Object? evolvesTo = null,}) {
  return _then(_ChainLinkDto(
species: null == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as ChainSpeciesDto,evolutionDetails: null == evolutionDetails ? _self._evolutionDetails : evolutionDetails // ignore: cast_nullable_to_non_nullable
as List<EvolutionDetailDto>,evolvesTo: null == evolvesTo ? _self._evolvesTo : evolvesTo // ignore: cast_nullable_to_non_nullable
as List<ChainLinkDto>,
  ));
}

/// Create a copy of ChainLinkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChainSpeciesDtoCopyWith<$Res> get species {
  
  return $ChainSpeciesDtoCopyWith<$Res>(_self.species, (value) {
    return _then(_self.copyWith(species: value));
  });
}
}


/// @nodoc
mixin _$ChainSpeciesDto {

 String get name; String get url;
/// Create a copy of ChainSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChainSpeciesDtoCopyWith<ChainSpeciesDto> get copyWith => _$ChainSpeciesDtoCopyWithImpl<ChainSpeciesDto>(this as ChainSpeciesDto, _$identity);

  /// Serializes this ChainSpeciesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChainSpeciesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChainSpeciesDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChainSpeciesDto;
  return Object.hash(runtimeType,_this.name,_this.url);
}

@override
String toString() {
  final _this = this as ChainSpeciesDto;
  return 'ChainSpeciesDto(name: ${_this.name}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $ChainSpeciesDtoCopyWith<$Res>  {
  factory $ChainSpeciesDtoCopyWith(ChainSpeciesDto value, $Res Function(ChainSpeciesDto) _then) = _$ChainSpeciesDtoCopyWithImpl;
@useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class _$ChainSpeciesDtoCopyWithImpl<$Res>
    implements $ChainSpeciesDtoCopyWith<$Res> {
  _$ChainSpeciesDtoCopyWithImpl(this._self, this._then);

  final ChainSpeciesDto _self;
  final $Res Function(ChainSpeciesDto) _then;

/// Create a copy of ChainSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,}) {
  return _then(ChainSpeciesDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChainSpeciesDto].
extension ChainSpeciesDtoPatterns on ChainSpeciesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChainSpeciesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChainSpeciesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChainSpeciesDto value)  $default,){
final _that = this;
switch (_that) {
case _ChainSpeciesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChainSpeciesDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChainSpeciesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChainSpeciesDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String url)  $default,) {final _that = this;
switch (_that) {
case _ChainSpeciesDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String url)?  $default,) {final _that = this;
switch (_that) {
case _ChainSpeciesDto() when $default != null:
return $default(_that.name,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChainSpeciesDto implements ChainSpeciesDto {
  const _ChainSpeciesDto({required this.name, required this.url});
  factory _ChainSpeciesDto.fromJson(Map<String, dynamic> json) => _$ChainSpeciesDtoFromJson(json);

@override final  String name;
@override final  String url;

/// Create a copy of ChainSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChainSpeciesDtoCopyWith<_ChainSpeciesDto> get copyWith => __$ChainSpeciesDtoCopyWithImpl<_ChainSpeciesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChainSpeciesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChainSpeciesDto&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,url);
}

@override
String toString() {
    return 'ChainSpeciesDto(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class _$ChainSpeciesDtoCopyWith<$Res> implements $ChainSpeciesDtoCopyWith<$Res> {
  factory _$ChainSpeciesDtoCopyWith(_ChainSpeciesDto value, $Res Function(_ChainSpeciesDto) _then) = __$ChainSpeciesDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class __$ChainSpeciesDtoCopyWithImpl<$Res>
    implements _$ChainSpeciesDtoCopyWith<$Res> {
  __$ChainSpeciesDtoCopyWithImpl(this._self, this._then);

  final _ChainSpeciesDto _self;
  final $Res Function(_ChainSpeciesDto) _then;

/// Create a copy of ChainSpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,}) {
  return _then(_ChainSpeciesDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EvolutionDetailDto {

 int? get minLevel; ItemRefDto? get item;
/// Create a copy of EvolutionDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolutionDetailDtoCopyWith<EvolutionDetailDto> get copyWith => _$EvolutionDetailDtoCopyWithImpl<EvolutionDetailDto>(this as EvolutionDetailDto, _$identity);

  /// Serializes this EvolutionDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvolutionDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvolutionDetailDto&&(identical(other.minLevel, _this.minLevel) || other.minLevel == _this.minLevel)&&(identical(other.item, _this.item) || other.item == _this.item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvolutionDetailDto;
  return Object.hash(runtimeType,_this.minLevel,_this.item);
}

@override
String toString() {
  final _this = this as EvolutionDetailDto;
  return 'EvolutionDetailDto(minLevel: ${_this.minLevel}, item: ${_this.item})';
}


}

/// @nodoc
abstract mixin class $EvolutionDetailDtoCopyWith<$Res>  {
  factory $EvolutionDetailDtoCopyWith(EvolutionDetailDto value, $Res Function(EvolutionDetailDto) _then) = _$EvolutionDetailDtoCopyWithImpl;
@useResult
$Res call({
 int? minLevel, ItemRefDto? item
});


$ItemRefDtoCopyWith<$Res>? get item;

}
/// @nodoc
class _$EvolutionDetailDtoCopyWithImpl<$Res>
    implements $EvolutionDetailDtoCopyWith<$Res> {
  _$EvolutionDetailDtoCopyWithImpl(this._self, this._then);

  final EvolutionDetailDto _self;
  final $Res Function(EvolutionDetailDto) _then;

/// Create a copy of EvolutionDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minLevel = freezed,Object? item = freezed,}) {
  return _then(EvolutionDetailDto(
minLevel: freezed == minLevel ? _self.minLevel : minLevel // ignore: cast_nullable_to_non_nullable
as int?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemRefDto?,
  ));
}
/// Create a copy of EvolutionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemRefDtoCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $ItemRefDtoCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvolutionDetailDto].
extension EvolutionDetailDtoPatterns on EvolutionDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvolutionDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvolutionDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvolutionDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _EvolutionDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvolutionDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvolutionDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? minLevel,  ItemRefDto? item)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvolutionDetailDto() when $default != null:
return $default(_that.minLevel,_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? minLevel,  ItemRefDto? item)  $default,) {final _that = this;
switch (_that) {
case _EvolutionDetailDto():
return $default(_that.minLevel,_that.item);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? minLevel,  ItemRefDto? item)?  $default,) {final _that = this;
switch (_that) {
case _EvolutionDetailDto() when $default != null:
return $default(_that.minLevel,_that.item);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvolutionDetailDto implements EvolutionDetailDto {
  const _EvolutionDetailDto({this.minLevel, this.item});
  factory _EvolutionDetailDto.fromJson(Map<String, dynamic> json) => _$EvolutionDetailDtoFromJson(json);

@override final  int? minLevel;
@override final  ItemRefDto? item;

/// Create a copy of EvolutionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolutionDetailDtoCopyWith<_EvolutionDetailDto> get copyWith => __$EvolutionDetailDtoCopyWithImpl<_EvolutionDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolutionDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvolutionDetailDto&&(identical(other.minLevel, minLevel) || other.minLevel == minLevel)&&(identical(other.item, item) || other.item == item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minLevel,item);
}

@override
String toString() {
    return 'EvolutionDetailDto(minLevel: $minLevel, item: $item)';
}


}

/// @nodoc
abstract mixin class _$EvolutionDetailDtoCopyWith<$Res> implements $EvolutionDetailDtoCopyWith<$Res> {
  factory _$EvolutionDetailDtoCopyWith(_EvolutionDetailDto value, $Res Function(_EvolutionDetailDto) _then) = __$EvolutionDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 int? minLevel, ItemRefDto? item
});


@override $ItemRefDtoCopyWith<$Res>? get item;

}
/// @nodoc
class __$EvolutionDetailDtoCopyWithImpl<$Res>
    implements _$EvolutionDetailDtoCopyWith<$Res> {
  __$EvolutionDetailDtoCopyWithImpl(this._self, this._then);

  final _EvolutionDetailDto _self;
  final $Res Function(_EvolutionDetailDto) _then;

/// Create a copy of EvolutionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minLevel = freezed,Object? item = freezed,}) {
  return _then(_EvolutionDetailDto(
minLevel: freezed == minLevel ? _self.minLevel : minLevel // ignore: cast_nullable_to_non_nullable
as int?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemRefDto?,
  ));
}

/// Create a copy of EvolutionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemRefDtoCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $ItemRefDtoCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$ItemRefDto {

 String get name;
/// Create a copy of ItemRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemRefDtoCopyWith<ItemRefDto> get copyWith => _$ItemRefDtoCopyWithImpl<ItemRefDto>(this as ItemRefDto, _$identity);

  /// Serializes this ItemRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemRefDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemRefDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as ItemRefDto;
  return 'ItemRefDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ItemRefDtoCopyWith<$Res>  {
  factory $ItemRefDtoCopyWith(ItemRefDto value, $Res Function(ItemRefDto) _then) = _$ItemRefDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$ItemRefDtoCopyWithImpl<$Res>
    implements $ItemRefDtoCopyWith<$Res> {
  _$ItemRefDtoCopyWithImpl(this._self, this._then);

  final ItemRefDto _self;
  final $Res Function(ItemRefDto) _then;

/// Create a copy of ItemRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(ItemRefDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemRefDto].
extension ItemRefDtoPatterns on ItemRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemRefDto value)  $default,){
final _that = this;
switch (_that) {
case _ItemRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _ItemRefDto() when $default != null:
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
case _ItemRefDto() when $default != null:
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
case _ItemRefDto():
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
case _ItemRefDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemRefDto implements ItemRefDto {
  const _ItemRefDto({required this.name});
  factory _ItemRefDto.fromJson(Map<String, dynamic> json) => _$ItemRefDtoFromJson(json);

@override final  String name;

/// Create a copy of ItemRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemRefDtoCopyWith<_ItemRefDto> get copyWith => __$ItemRefDtoCopyWithImpl<_ItemRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemRefDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ItemRefDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$ItemRefDtoCopyWith<$Res> implements $ItemRefDtoCopyWith<$Res> {
  factory _$ItemRefDtoCopyWith(_ItemRefDto value, $Res Function(_ItemRefDto) _then) = __$ItemRefDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$ItemRefDtoCopyWithImpl<$Res>
    implements _$ItemRefDtoCopyWith<$Res> {
  __$ItemRefDtoCopyWithImpl(this._self, this._then);

  final _ItemRefDto _self;
  final $Res Function(_ItemRefDto) _then;

/// Create a copy of ItemRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_ItemRefDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
