// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'type_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TypeDto {

 List<TypePokemonDto> get pokemon;
/// Create a copy of TypeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypeDtoCopyWith<TypeDto> get copyWith => _$TypeDtoCopyWithImpl<TypeDto>(this as TypeDto, _$identity);

  /// Serializes this TypeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TypeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TypeDto&&const DeepCollectionEquality().equals(other.pokemon, _this.pokemon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TypeDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pokemon));
}

@override
String toString() {
  final _this = this as TypeDto;
  return 'TypeDto(pokemon: ${_this.pokemon})';
}


}

/// @nodoc
abstract mixin class $TypeDtoCopyWith<$Res>  {
  factory $TypeDtoCopyWith(TypeDto value, $Res Function(TypeDto) _then) = _$TypeDtoCopyWithImpl;
@useResult
$Res call({
 List<TypePokemonDto> pokemon
});




}
/// @nodoc
class _$TypeDtoCopyWithImpl<$Res>
    implements $TypeDtoCopyWith<$Res> {
  _$TypeDtoCopyWithImpl(this._self, this._then);

  final TypeDto _self;
  final $Res Function(TypeDto) _then;

/// Create a copy of TypeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pokemon = null,}) {
  return _then(TypeDto(
pokemon: null == pokemon ? _self.pokemon : pokemon // ignore: cast_nullable_to_non_nullable
as List<TypePokemonDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [TypeDto].
extension TypeDtoPatterns on TypeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TypeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TypeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TypeDto value)  $default,){
final _that = this;
switch (_that) {
case _TypeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TypeDto value)?  $default,){
final _that = this;
switch (_that) {
case _TypeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TypePokemonDto> pokemon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TypeDto() when $default != null:
return $default(_that.pokemon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TypePokemonDto> pokemon)  $default,) {final _that = this;
switch (_that) {
case _TypeDto():
return $default(_that.pokemon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TypePokemonDto> pokemon)?  $default,) {final _that = this;
switch (_that) {
case _TypeDto() when $default != null:
return $default(_that.pokemon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TypeDto implements TypeDto {
  const _TypeDto({ List<TypePokemonDto> pokemon = const []}): _pokemon = pokemon;
  factory _TypeDto.fromJson(Map<String, dynamic> json) => _$TypeDtoFromJson(json);

 final  List<TypePokemonDto> _pokemon;
@override@JsonKey() List<TypePokemonDto> get pokemon {
  if (_pokemon is EqualUnmodifiableListView) return _pokemon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pokemon);
}


/// Create a copy of TypeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TypeDtoCopyWith<_TypeDto> get copyWith => __$TypeDtoCopyWithImpl<_TypeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TypeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TypeDto&&const DeepCollectionEquality().equals(other.pokemon, _pokemon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pokemon));
}

@override
String toString() {
    return 'TypeDto(pokemon: $pokemon)';
}


}

/// @nodoc
abstract mixin class _$TypeDtoCopyWith<$Res> implements $TypeDtoCopyWith<$Res> {
  factory _$TypeDtoCopyWith(_TypeDto value, $Res Function(_TypeDto) _then) = __$TypeDtoCopyWithImpl;
@override @useResult
$Res call({
 List<TypePokemonDto> pokemon
});




}
/// @nodoc
class __$TypeDtoCopyWithImpl<$Res>
    implements _$TypeDtoCopyWith<$Res> {
  __$TypeDtoCopyWithImpl(this._self, this._then);

  final _TypeDto _self;
  final $Res Function(_TypeDto) _then;

/// Create a copy of TypeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pokemon = null,}) {
  return _then(_TypeDto(
pokemon: null == pokemon ? _self._pokemon : pokemon // ignore: cast_nullable_to_non_nullable
as List<TypePokemonDto>,
  ));
}


}


/// @nodoc
mixin _$TypePokemonDto {

 PokemonListItemDto get pokemon;
/// Create a copy of TypePokemonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypePokemonDtoCopyWith<TypePokemonDto> get copyWith => _$TypePokemonDtoCopyWithImpl<TypePokemonDto>(this as TypePokemonDto, _$identity);

  /// Serializes this TypePokemonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TypePokemonDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TypePokemonDto&&(identical(other.pokemon, _this.pokemon) || other.pokemon == _this.pokemon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TypePokemonDto;
  return Object.hash(runtimeType,_this.pokemon);
}

@override
String toString() {
  final _this = this as TypePokemonDto;
  return 'TypePokemonDto(pokemon: ${_this.pokemon})';
}


}

/// @nodoc
abstract mixin class $TypePokemonDtoCopyWith<$Res>  {
  factory $TypePokemonDtoCopyWith(TypePokemonDto value, $Res Function(TypePokemonDto) _then) = _$TypePokemonDtoCopyWithImpl;
@useResult
$Res call({
 PokemonListItemDto pokemon
});


$PokemonListItemDtoCopyWith<$Res> get pokemon;

}
/// @nodoc
class _$TypePokemonDtoCopyWithImpl<$Res>
    implements $TypePokemonDtoCopyWith<$Res> {
  _$TypePokemonDtoCopyWithImpl(this._self, this._then);

  final TypePokemonDto _self;
  final $Res Function(TypePokemonDto) _then;

/// Create a copy of TypePokemonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pokemon = null,}) {
  return _then(TypePokemonDto(
pokemon: null == pokemon ? _self.pokemon : pokemon // ignore: cast_nullable_to_non_nullable
as PokemonListItemDto,
  ));
}
/// Create a copy of TypePokemonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonListItemDtoCopyWith<$Res> get pokemon {
  
  return $PokemonListItemDtoCopyWith<$Res>(_self.pokemon, (value) {
    return _then(_self.copyWith(pokemon: value));
  });
}
}


/// Adds pattern-matching-related methods to [TypePokemonDto].
extension TypePokemonDtoPatterns on TypePokemonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TypePokemonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TypePokemonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TypePokemonDto value)  $default,){
final _that = this;
switch (_that) {
case _TypePokemonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TypePokemonDto value)?  $default,){
final _that = this;
switch (_that) {
case _TypePokemonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PokemonListItemDto pokemon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TypePokemonDto() when $default != null:
return $default(_that.pokemon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PokemonListItemDto pokemon)  $default,) {final _that = this;
switch (_that) {
case _TypePokemonDto():
return $default(_that.pokemon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PokemonListItemDto pokemon)?  $default,) {final _that = this;
switch (_that) {
case _TypePokemonDto() when $default != null:
return $default(_that.pokemon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TypePokemonDto implements TypePokemonDto {
  const _TypePokemonDto({required this.pokemon});
  factory _TypePokemonDto.fromJson(Map<String, dynamic> json) => _$TypePokemonDtoFromJson(json);

@override final  PokemonListItemDto pokemon;

/// Create a copy of TypePokemonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TypePokemonDtoCopyWith<_TypePokemonDto> get copyWith => __$TypePokemonDtoCopyWithImpl<_TypePokemonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TypePokemonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TypePokemonDto&&(identical(other.pokemon, pokemon) || other.pokemon == pokemon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pokemon);
}

@override
String toString() {
    return 'TypePokemonDto(pokemon: $pokemon)';
}


}

/// @nodoc
abstract mixin class _$TypePokemonDtoCopyWith<$Res> implements $TypePokemonDtoCopyWith<$Res> {
  factory _$TypePokemonDtoCopyWith(_TypePokemonDto value, $Res Function(_TypePokemonDto) _then) = __$TypePokemonDtoCopyWithImpl;
@override @useResult
$Res call({
 PokemonListItemDto pokemon
});


@override $PokemonListItemDtoCopyWith<$Res> get pokemon;

}
/// @nodoc
class __$TypePokemonDtoCopyWithImpl<$Res>
    implements _$TypePokemonDtoCopyWith<$Res> {
  __$TypePokemonDtoCopyWithImpl(this._self, this._then);

  final _TypePokemonDto _self;
  final $Res Function(_TypePokemonDto) _then;

/// Create a copy of TypePokemonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pokemon = null,}) {
  return _then(_TypePokemonDto(
pokemon: null == pokemon ? _self.pokemon : pokemon // ignore: cast_nullable_to_non_nullable
as PokemonListItemDto,
  ));
}

/// Create a copy of TypePokemonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonListItemDtoCopyWith<$Res> get pokemon {
  
  return $PokemonListItemDtoCopyWith<$Res>(_self.pokemon, (value) {
    return _then(_self.copyWith(pokemon: value));
  });
}
}

// dart format on
