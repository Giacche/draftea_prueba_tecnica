// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonDetailDto {

 int get id; String get name; int get height; int get weight; List<TypeSlotDto> get types; List<StatSlotDto> get stats; List<AbilitySlotDto> get abilities; SpritesDto get sprites;
/// Create a copy of PokemonDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonDetailDtoCopyWith<PokemonDetailDto> get copyWith => _$PokemonDetailDtoCopyWithImpl<PokemonDetailDto>(this as PokemonDetailDto, _$identity);

  /// Serializes this PokemonDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.stats, _this.stats)&&const DeepCollectionEquality().equals(other.abilities, _this.abilities)&&(identical(other.sprites, _this.sprites) || other.sprites == _this.sprites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonDetailDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.height,_this.weight,const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.stats),const DeepCollectionEquality().hash(_this.abilities),_this.sprites);
}

@override
String toString() {
  final _this = this as PokemonDetailDto;
  return 'PokemonDetailDto(id: ${_this.id}, name: ${_this.name}, height: ${_this.height}, weight: ${_this.weight}, types: ${_this.types}, stats: ${_this.stats}, abilities: ${_this.abilities}, sprites: ${_this.sprites})';
}


}

/// @nodoc
abstract mixin class $PokemonDetailDtoCopyWith<$Res>  {
  factory $PokemonDetailDtoCopyWith(PokemonDetailDto value, $Res Function(PokemonDetailDto) _then) = _$PokemonDetailDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, int height, int weight, List<TypeSlotDto> types, List<StatSlotDto> stats, List<AbilitySlotDto> abilities, SpritesDto sprites
});


$SpritesDtoCopyWith<$Res> get sprites;

}
/// @nodoc
class _$PokemonDetailDtoCopyWithImpl<$Res>
    implements $PokemonDetailDtoCopyWith<$Res> {
  _$PokemonDetailDtoCopyWithImpl(this._self, this._then);

  final PokemonDetailDto _self;
  final $Res Function(PokemonDetailDto) _then;

/// Create a copy of PokemonDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? types = null,Object? stats = null,Object? abilities = null,Object? sprites = null,}) {
  return _then(PokemonDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<TypeSlotDto>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<StatSlotDto>,abilities: null == abilities ? _self.abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<AbilitySlotDto>,sprites: null == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as SpritesDto,
  ));
}
/// Create a copy of PokemonDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpritesDtoCopyWith<$Res> get sprites {
  
  return $SpritesDtoCopyWith<$Res>(_self.sprites, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonDetailDto].
extension PokemonDetailDtoPatterns on PokemonDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight,  List<TypeSlotDto> types,  List<StatSlotDto> stats,  List<AbilitySlotDto> abilities,  SpritesDto sprites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonDetailDto() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.types,_that.stats,_that.abilities,_that.sprites);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight,  List<TypeSlotDto> types,  List<StatSlotDto> stats,  List<AbilitySlotDto> abilities,  SpritesDto sprites)  $default,) {final _that = this;
switch (_that) {
case _PokemonDetailDto():
return $default(_that.id,_that.name,_that.height,_that.weight,_that.types,_that.stats,_that.abilities,_that.sprites);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int height,  int weight,  List<TypeSlotDto> types,  List<StatSlotDto> stats,  List<AbilitySlotDto> abilities,  SpritesDto sprites)?  $default,) {final _that = this;
switch (_that) {
case _PokemonDetailDto() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.types,_that.stats,_that.abilities,_that.sprites);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonDetailDto implements PokemonDetailDto {
  const _PokemonDetailDto({required this.id, required this.name, required this.height, required this.weight, required  List<TypeSlotDto> types, required  List<StatSlotDto> stats, required  List<AbilitySlotDto> abilities, required this.sprites}): _types = types,_stats = stats,_abilities = abilities;
  factory _PokemonDetailDto.fromJson(Map<String, dynamic> json) => _$PokemonDetailDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  int height;
@override final  int weight;
 final  List<TypeSlotDto> _types;
@override List<TypeSlotDto> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<StatSlotDto> _stats;
@override List<StatSlotDto> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}

 final  List<AbilitySlotDto> _abilities;
@override List<AbilitySlotDto> get abilities {
  if (_abilities is EqualUnmodifiableListView) return _abilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abilities);
}

@override final  SpritesDto sprites;

/// Create a copy of PokemonDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonDetailDtoCopyWith<_PokemonDetailDto> get copyWith => __$PokemonDetailDtoCopyWithImpl<_PokemonDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.stats, _stats)&&const DeepCollectionEquality().equals(other.abilities, _abilities)&&(identical(other.sprites, sprites) || other.sprites == sprites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,height,weight,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_stats),const DeepCollectionEquality().hash(_abilities),sprites);
}

@override
String toString() {
    return 'PokemonDetailDto(id: $id, name: $name, height: $height, weight: $weight, types: $types, stats: $stats, abilities: $abilities, sprites: $sprites)';
}


}

/// @nodoc
abstract mixin class _$PokemonDetailDtoCopyWith<$Res> implements $PokemonDetailDtoCopyWith<$Res> {
  factory _$PokemonDetailDtoCopyWith(_PokemonDetailDto value, $Res Function(_PokemonDetailDto) _then) = __$PokemonDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int height, int weight, List<TypeSlotDto> types, List<StatSlotDto> stats, List<AbilitySlotDto> abilities, SpritesDto sprites
});


@override $SpritesDtoCopyWith<$Res> get sprites;

}
/// @nodoc
class __$PokemonDetailDtoCopyWithImpl<$Res>
    implements _$PokemonDetailDtoCopyWith<$Res> {
  __$PokemonDetailDtoCopyWithImpl(this._self, this._then);

  final _PokemonDetailDto _self;
  final $Res Function(_PokemonDetailDto) _then;

/// Create a copy of PokemonDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? types = null,Object? stats = null,Object? abilities = null,Object? sprites = null,}) {
  return _then(_PokemonDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<TypeSlotDto>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<StatSlotDto>,abilities: null == abilities ? _self._abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<AbilitySlotDto>,sprites: null == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as SpritesDto,
  ));
}

/// Create a copy of PokemonDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpritesDtoCopyWith<$Res> get sprites {
  
  return $SpritesDtoCopyWith<$Res>(_self.sprites, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// @nodoc
mixin _$NamedResourceDto {

 String get name;
/// Create a copy of NamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<NamedResourceDto> get copyWith => _$NamedResourceDtoCopyWithImpl<NamedResourceDto>(this as NamedResourceDto, _$identity);

  /// Serializes this NamedResourceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NamedResourceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedResourceDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NamedResourceDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as NamedResourceDto;
  return 'NamedResourceDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $NamedResourceDtoCopyWith<$Res>  {
  factory $NamedResourceDtoCopyWith(NamedResourceDto value, $Res Function(NamedResourceDto) _then) = _$NamedResourceDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$NamedResourceDtoCopyWithImpl<$Res>
    implements $NamedResourceDtoCopyWith<$Res> {
  _$NamedResourceDtoCopyWithImpl(this._self, this._then);

  final NamedResourceDto _self;
  final $Res Function(NamedResourceDto) _then;

/// Create a copy of NamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(NamedResourceDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedResourceDto].
extension NamedResourceDtoPatterns on NamedResourceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedResourceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedResourceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedResourceDto value)  $default,){
final _that = this;
switch (_that) {
case _NamedResourceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedResourceDto value)?  $default,){
final _that = this;
switch (_that) {
case _NamedResourceDto() when $default != null:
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
case _NamedResourceDto() when $default != null:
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
case _NamedResourceDto():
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
case _NamedResourceDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedResourceDto implements NamedResourceDto {
  const _NamedResourceDto({required this.name});
  factory _NamedResourceDto.fromJson(Map<String, dynamic> json) => _$NamedResourceDtoFromJson(json);

@override final  String name;

/// Create a copy of NamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedResourceDtoCopyWith<_NamedResourceDto> get copyWith => __$NamedResourceDtoCopyWithImpl<_NamedResourceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedResourceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedResourceDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'NamedResourceDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$NamedResourceDtoCopyWith<$Res> implements $NamedResourceDtoCopyWith<$Res> {
  factory _$NamedResourceDtoCopyWith(_NamedResourceDto value, $Res Function(_NamedResourceDto) _then) = __$NamedResourceDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$NamedResourceDtoCopyWithImpl<$Res>
    implements _$NamedResourceDtoCopyWith<$Res> {
  __$NamedResourceDtoCopyWithImpl(this._self, this._then);

  final _NamedResourceDto _self;
  final $Res Function(_NamedResourceDto) _then;

/// Create a copy of NamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_NamedResourceDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TypeSlotDto {

 int get slot; NamedResourceDto get type;
/// Create a copy of TypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypeSlotDtoCopyWith<TypeSlotDto> get copyWith => _$TypeSlotDtoCopyWithImpl<TypeSlotDto>(this as TypeSlotDto, _$identity);

  /// Serializes this TypeSlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TypeSlotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TypeSlotDto&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TypeSlotDto;
  return Object.hash(runtimeType,_this.slot,_this.type);
}

@override
String toString() {
  final _this = this as TypeSlotDto;
  return 'TypeSlotDto(slot: ${_this.slot}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $TypeSlotDtoCopyWith<$Res>  {
  factory $TypeSlotDtoCopyWith(TypeSlotDto value, $Res Function(TypeSlotDto) _then) = _$TypeSlotDtoCopyWithImpl;
@useResult
$Res call({
 int slot, NamedResourceDto type
});


$NamedResourceDtoCopyWith<$Res> get type;

}
/// @nodoc
class _$TypeSlotDtoCopyWithImpl<$Res>
    implements $TypeSlotDtoCopyWith<$Res> {
  _$TypeSlotDtoCopyWithImpl(this._self, this._then);

  final TypeSlotDto _self;
  final $Res Function(TypeSlotDto) _then;

/// Create a copy of TypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slot = null,Object? type = null,}) {
  return _then(TypeSlotDto(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NamedResourceDto,
  ));
}
/// Create a copy of TypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<$Res> get type {
  
  return $NamedResourceDtoCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// Adds pattern-matching-related methods to [TypeSlotDto].
extension TypeSlotDtoPatterns on TypeSlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TypeSlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TypeSlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TypeSlotDto value)  $default,){
final _that = this;
switch (_that) {
case _TypeSlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TypeSlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _TypeSlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int slot,  NamedResourceDto type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TypeSlotDto() when $default != null:
return $default(_that.slot,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int slot,  NamedResourceDto type)  $default,) {final _that = this;
switch (_that) {
case _TypeSlotDto():
return $default(_that.slot,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int slot,  NamedResourceDto type)?  $default,) {final _that = this;
switch (_that) {
case _TypeSlotDto() when $default != null:
return $default(_that.slot,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TypeSlotDto implements TypeSlotDto {
  const _TypeSlotDto({required this.slot, required this.type});
  factory _TypeSlotDto.fromJson(Map<String, dynamic> json) => _$TypeSlotDtoFromJson(json);

@override final  int slot;
@override final  NamedResourceDto type;

/// Create a copy of TypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TypeSlotDtoCopyWith<_TypeSlotDto> get copyWith => __$TypeSlotDtoCopyWithImpl<_TypeSlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TypeSlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TypeSlotDto&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slot,type);
}

@override
String toString() {
    return 'TypeSlotDto(slot: $slot, type: $type)';
}


}

/// @nodoc
abstract mixin class _$TypeSlotDtoCopyWith<$Res> implements $TypeSlotDtoCopyWith<$Res> {
  factory _$TypeSlotDtoCopyWith(_TypeSlotDto value, $Res Function(_TypeSlotDto) _then) = __$TypeSlotDtoCopyWithImpl;
@override @useResult
$Res call({
 int slot, NamedResourceDto type
});


@override $NamedResourceDtoCopyWith<$Res> get type;

}
/// @nodoc
class __$TypeSlotDtoCopyWithImpl<$Res>
    implements _$TypeSlotDtoCopyWith<$Res> {
  __$TypeSlotDtoCopyWithImpl(this._self, this._then);

  final _TypeSlotDto _self;
  final $Res Function(_TypeSlotDto) _then;

/// Create a copy of TypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slot = null,Object? type = null,}) {
  return _then(_TypeSlotDto(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NamedResourceDto,
  ));
}

/// Create a copy of TypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<$Res> get type {
  
  return $NamedResourceDtoCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// @nodoc
mixin _$StatSlotDto {

 int get baseStat; NamedResourceDto get stat;
/// Create a copy of StatSlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatSlotDtoCopyWith<StatSlotDto> get copyWith => _$StatSlotDtoCopyWithImpl<StatSlotDto>(this as StatSlotDto, _$identity);

  /// Serializes this StatSlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatSlotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatSlotDto&&(identical(other.baseStat, _this.baseStat) || other.baseStat == _this.baseStat)&&(identical(other.stat, _this.stat) || other.stat == _this.stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatSlotDto;
  return Object.hash(runtimeType,_this.baseStat,_this.stat);
}

@override
String toString() {
  final _this = this as StatSlotDto;
  return 'StatSlotDto(baseStat: ${_this.baseStat}, stat: ${_this.stat})';
}


}

/// @nodoc
abstract mixin class $StatSlotDtoCopyWith<$Res>  {
  factory $StatSlotDtoCopyWith(StatSlotDto value, $Res Function(StatSlotDto) _then) = _$StatSlotDtoCopyWithImpl;
@useResult
$Res call({
 int baseStat, NamedResourceDto stat
});


$NamedResourceDtoCopyWith<$Res> get stat;

}
/// @nodoc
class _$StatSlotDtoCopyWithImpl<$Res>
    implements $StatSlotDtoCopyWith<$Res> {
  _$StatSlotDtoCopyWithImpl(this._self, this._then);

  final StatSlotDto _self;
  final $Res Function(StatSlotDto) _then;

/// Create a copy of StatSlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseStat = null,Object? stat = null,}) {
  return _then(StatSlotDto(
baseStat: null == baseStat ? _self.baseStat : baseStat // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as NamedResourceDto,
  ));
}
/// Create a copy of StatSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<$Res> get stat {
  
  return $NamedResourceDtoCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatSlotDto].
extension StatSlotDtoPatterns on StatSlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatSlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatSlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatSlotDto value)  $default,){
final _that = this;
switch (_that) {
case _StatSlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatSlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _StatSlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int baseStat,  NamedResourceDto stat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatSlotDto() when $default != null:
return $default(_that.baseStat,_that.stat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int baseStat,  NamedResourceDto stat)  $default,) {final _that = this;
switch (_that) {
case _StatSlotDto():
return $default(_that.baseStat,_that.stat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int baseStat,  NamedResourceDto stat)?  $default,) {final _that = this;
switch (_that) {
case _StatSlotDto() when $default != null:
return $default(_that.baseStat,_that.stat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatSlotDto implements StatSlotDto {
  const _StatSlotDto({required this.baseStat, required this.stat});
  factory _StatSlotDto.fromJson(Map<String, dynamic> json) => _$StatSlotDtoFromJson(json);

@override final  int baseStat;
@override final  NamedResourceDto stat;

/// Create a copy of StatSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatSlotDtoCopyWith<_StatSlotDto> get copyWith => __$StatSlotDtoCopyWithImpl<_StatSlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatSlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatSlotDto&&(identical(other.baseStat, baseStat) || other.baseStat == baseStat)&&(identical(other.stat, stat) || other.stat == stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseStat,stat);
}

@override
String toString() {
    return 'StatSlotDto(baseStat: $baseStat, stat: $stat)';
}


}

/// @nodoc
abstract mixin class _$StatSlotDtoCopyWith<$Res> implements $StatSlotDtoCopyWith<$Res> {
  factory _$StatSlotDtoCopyWith(_StatSlotDto value, $Res Function(_StatSlotDto) _then) = __$StatSlotDtoCopyWithImpl;
@override @useResult
$Res call({
 int baseStat, NamedResourceDto stat
});


@override $NamedResourceDtoCopyWith<$Res> get stat;

}
/// @nodoc
class __$StatSlotDtoCopyWithImpl<$Res>
    implements _$StatSlotDtoCopyWith<$Res> {
  __$StatSlotDtoCopyWithImpl(this._self, this._then);

  final _StatSlotDto _self;
  final $Res Function(_StatSlotDto) _then;

/// Create a copy of StatSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseStat = null,Object? stat = null,}) {
  return _then(_StatSlotDto(
baseStat: null == baseStat ? _self.baseStat : baseStat // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as NamedResourceDto,
  ));
}

/// Create a copy of StatSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<$Res> get stat {
  
  return $NamedResourceDtoCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// @nodoc
mixin _$AbilitySlotDto {

 NamedResourceDto get ability; bool get isHidden;
/// Create a copy of AbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbilitySlotDtoCopyWith<AbilitySlotDto> get copyWith => _$AbilitySlotDtoCopyWithImpl<AbilitySlotDto>(this as AbilitySlotDto, _$identity);

  /// Serializes this AbilitySlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbilitySlotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbilitySlotDto&&(identical(other.ability, _this.ability) || other.ability == _this.ability)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbilitySlotDto;
  return Object.hash(runtimeType,_this.ability,_this.isHidden);
}

@override
String toString() {
  final _this = this as AbilitySlotDto;
  return 'AbilitySlotDto(ability: ${_this.ability}, isHidden: ${_this.isHidden})';
}


}

/// @nodoc
abstract mixin class $AbilitySlotDtoCopyWith<$Res>  {
  factory $AbilitySlotDtoCopyWith(AbilitySlotDto value, $Res Function(AbilitySlotDto) _then) = _$AbilitySlotDtoCopyWithImpl;
@useResult
$Res call({
 NamedResourceDto ability, bool isHidden
});


$NamedResourceDtoCopyWith<$Res> get ability;

}
/// @nodoc
class _$AbilitySlotDtoCopyWithImpl<$Res>
    implements $AbilitySlotDtoCopyWith<$Res> {
  _$AbilitySlotDtoCopyWithImpl(this._self, this._then);

  final AbilitySlotDto _self;
  final $Res Function(AbilitySlotDto) _then;

/// Create a copy of AbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ability = null,Object? isHidden = null,}) {
  return _then(AbilitySlotDto(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as NamedResourceDto,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<$Res> get ability {
  
  return $NamedResourceDtoCopyWith<$Res>(_self.ability, (value) {
    return _then(_self.copyWith(ability: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbilitySlotDto].
extension AbilitySlotDtoPatterns on AbilitySlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbilitySlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbilitySlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbilitySlotDto value)  $default,){
final _that = this;
switch (_that) {
case _AbilitySlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbilitySlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbilitySlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NamedResourceDto ability,  bool isHidden)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbilitySlotDto() when $default != null:
return $default(_that.ability,_that.isHidden);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NamedResourceDto ability,  bool isHidden)  $default,) {final _that = this;
switch (_that) {
case _AbilitySlotDto():
return $default(_that.ability,_that.isHidden);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NamedResourceDto ability,  bool isHidden)?  $default,) {final _that = this;
switch (_that) {
case _AbilitySlotDto() when $default != null:
return $default(_that.ability,_that.isHidden);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbilitySlotDto implements AbilitySlotDto {
  const _AbilitySlotDto({required this.ability, this.isHidden = false});
  factory _AbilitySlotDto.fromJson(Map<String, dynamic> json) => _$AbilitySlotDtoFromJson(json);

@override final  NamedResourceDto ability;
@override@JsonKey() final  bool isHidden;

/// Create a copy of AbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbilitySlotDtoCopyWith<_AbilitySlotDto> get copyWith => __$AbilitySlotDtoCopyWithImpl<_AbilitySlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbilitySlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbilitySlotDto&&(identical(other.ability, ability) || other.ability == ability)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ability,isHidden);
}

@override
String toString() {
    return 'AbilitySlotDto(ability: $ability, isHidden: $isHidden)';
}


}

/// @nodoc
abstract mixin class _$AbilitySlotDtoCopyWith<$Res> implements $AbilitySlotDtoCopyWith<$Res> {
  factory _$AbilitySlotDtoCopyWith(_AbilitySlotDto value, $Res Function(_AbilitySlotDto) _then) = __$AbilitySlotDtoCopyWithImpl;
@override @useResult
$Res call({
 NamedResourceDto ability, bool isHidden
});


@override $NamedResourceDtoCopyWith<$Res> get ability;

}
/// @nodoc
class __$AbilitySlotDtoCopyWithImpl<$Res>
    implements _$AbilitySlotDtoCopyWith<$Res> {
  __$AbilitySlotDtoCopyWithImpl(this._self, this._then);

  final _AbilitySlotDto _self;
  final $Res Function(_AbilitySlotDto) _then;

/// Create a copy of AbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ability = null,Object? isHidden = null,}) {
  return _then(_AbilitySlotDto(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as NamedResourceDto,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceDtoCopyWith<$Res> get ability {
  
  return $NamedResourceDtoCopyWith<$Res>(_self.ability, (value) {
    return _then(_self.copyWith(ability: value));
  });
}
}


/// @nodoc
mixin _$SpritesDto {

 String? get frontDefault; OtherSpritesDto? get other;
/// Create a copy of SpritesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpritesDtoCopyWith<SpritesDto> get copyWith => _$SpritesDtoCopyWithImpl<SpritesDto>(this as SpritesDto, _$identity);

  /// Serializes this SpritesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpritesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpritesDto&&(identical(other.frontDefault, _this.frontDefault) || other.frontDefault == _this.frontDefault)&&(identical(other.other, _this.other) || other.other == _this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpritesDto;
  return Object.hash(runtimeType,_this.frontDefault,_this.other);
}

@override
String toString() {
  final _this = this as SpritesDto;
  return 'SpritesDto(frontDefault: ${_this.frontDefault}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $SpritesDtoCopyWith<$Res>  {
  factory $SpritesDtoCopyWith(SpritesDto value, $Res Function(SpritesDto) _then) = _$SpritesDtoCopyWithImpl;
@useResult
$Res call({
 String? frontDefault, OtherSpritesDto? other
});


$OtherSpritesDtoCopyWith<$Res>? get other;

}
/// @nodoc
class _$SpritesDtoCopyWithImpl<$Res>
    implements $SpritesDtoCopyWith<$Res> {
  _$SpritesDtoCopyWithImpl(this._self, this._then);

  final SpritesDto _self;
  final $Res Function(SpritesDto) _then;

/// Create a copy of SpritesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontDefault = freezed,Object? other = freezed,}) {
  return _then(SpritesDto(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as OtherSpritesDto?,
  ));
}
/// Create a copy of SpritesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtherSpritesDtoCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $OtherSpritesDtoCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// Adds pattern-matching-related methods to [SpritesDto].
extension SpritesDtoPatterns on SpritesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpritesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpritesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpritesDto value)  $default,){
final _that = this;
switch (_that) {
case _SpritesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpritesDto value)?  $default,){
final _that = this;
switch (_that) {
case _SpritesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? frontDefault,  OtherSpritesDto? other)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpritesDto() when $default != null:
return $default(_that.frontDefault,_that.other);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? frontDefault,  OtherSpritesDto? other)  $default,) {final _that = this;
switch (_that) {
case _SpritesDto():
return $default(_that.frontDefault,_that.other);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? frontDefault,  OtherSpritesDto? other)?  $default,) {final _that = this;
switch (_that) {
case _SpritesDto() when $default != null:
return $default(_that.frontDefault,_that.other);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpritesDto implements SpritesDto {
  const _SpritesDto({this.frontDefault, this.other});
  factory _SpritesDto.fromJson(Map<String, dynamic> json) => _$SpritesDtoFromJson(json);

@override final  String? frontDefault;
@override final  OtherSpritesDto? other;

/// Create a copy of SpritesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpritesDtoCopyWith<_SpritesDto> get copyWith => __$SpritesDtoCopyWithImpl<_SpritesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpritesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpritesDto&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault)&&(identical(other.other, this.other) || other.other == this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,frontDefault,other);
}

@override
String toString() {
    return 'SpritesDto(frontDefault: $frontDefault, other: $other)';
}


}

/// @nodoc
abstract mixin class _$SpritesDtoCopyWith<$Res> implements $SpritesDtoCopyWith<$Res> {
  factory _$SpritesDtoCopyWith(_SpritesDto value, $Res Function(_SpritesDto) _then) = __$SpritesDtoCopyWithImpl;
@override @useResult
$Res call({
 String? frontDefault, OtherSpritesDto? other
});


@override $OtherSpritesDtoCopyWith<$Res>? get other;

}
/// @nodoc
class __$SpritesDtoCopyWithImpl<$Res>
    implements _$SpritesDtoCopyWith<$Res> {
  __$SpritesDtoCopyWithImpl(this._self, this._then);

  final _SpritesDto _self;
  final $Res Function(_SpritesDto) _then;

/// Create a copy of SpritesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontDefault = freezed,Object? other = freezed,}) {
  return _then(_SpritesDto(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as OtherSpritesDto?,
  ));
}

/// Create a copy of SpritesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtherSpritesDtoCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $OtherSpritesDtoCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// @nodoc
mixin _$OtherSpritesDto {

@JsonKey(name: 'official-artwork') ArtworkDto? get officialArtwork;
/// Create a copy of OtherSpritesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtherSpritesDtoCopyWith<OtherSpritesDto> get copyWith => _$OtherSpritesDtoCopyWithImpl<OtherSpritesDto>(this as OtherSpritesDto, _$identity);

  /// Serializes this OtherSpritesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OtherSpritesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtherSpritesDto&&(identical(other.officialArtwork, _this.officialArtwork) || other.officialArtwork == _this.officialArtwork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OtherSpritesDto;
  return Object.hash(runtimeType,_this.officialArtwork);
}

@override
String toString() {
  final _this = this as OtherSpritesDto;
  return 'OtherSpritesDto(officialArtwork: ${_this.officialArtwork})';
}


}

/// @nodoc
abstract mixin class $OtherSpritesDtoCopyWith<$Res>  {
  factory $OtherSpritesDtoCopyWith(OtherSpritesDto value, $Res Function(OtherSpritesDto) _then) = _$OtherSpritesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'official-artwork') ArtworkDto? officialArtwork
});


$ArtworkDtoCopyWith<$Res>? get officialArtwork;

}
/// @nodoc
class _$OtherSpritesDtoCopyWithImpl<$Res>
    implements $OtherSpritesDtoCopyWith<$Res> {
  _$OtherSpritesDtoCopyWithImpl(this._self, this._then);

  final OtherSpritesDto _self;
  final $Res Function(OtherSpritesDto) _then;

/// Create a copy of OtherSpritesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? officialArtwork = freezed,}) {
  return _then(OtherSpritesDto(
officialArtwork: freezed == officialArtwork ? _self.officialArtwork : officialArtwork // ignore: cast_nullable_to_non_nullable
as ArtworkDto?,
  ));
}
/// Create a copy of OtherSpritesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArtworkDtoCopyWith<$Res>? get officialArtwork {
    if (_self.officialArtwork == null) {
    return null;
  }

  return $ArtworkDtoCopyWith<$Res>(_self.officialArtwork!, (value) {
    return _then(_self.copyWith(officialArtwork: value));
  });
}
}


/// Adds pattern-matching-related methods to [OtherSpritesDto].
extension OtherSpritesDtoPatterns on OtherSpritesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtherSpritesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtherSpritesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtherSpritesDto value)  $default,){
final _that = this;
switch (_that) {
case _OtherSpritesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtherSpritesDto value)?  $default,){
final _that = this;
switch (_that) {
case _OtherSpritesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'official-artwork')  ArtworkDto? officialArtwork)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtherSpritesDto() when $default != null:
return $default(_that.officialArtwork);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'official-artwork')  ArtworkDto? officialArtwork)  $default,) {final _that = this;
switch (_that) {
case _OtherSpritesDto():
return $default(_that.officialArtwork);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'official-artwork')  ArtworkDto? officialArtwork)?  $default,) {final _that = this;
switch (_that) {
case _OtherSpritesDto() when $default != null:
return $default(_that.officialArtwork);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtherSpritesDto implements OtherSpritesDto {
  const _OtherSpritesDto({@JsonKey(name: 'official-artwork') this.officialArtwork});
  factory _OtherSpritesDto.fromJson(Map<String, dynamic> json) => _$OtherSpritesDtoFromJson(json);

@override@JsonKey(name: 'official-artwork') final  ArtworkDto? officialArtwork;

/// Create a copy of OtherSpritesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtherSpritesDtoCopyWith<_OtherSpritesDto> get copyWith => __$OtherSpritesDtoCopyWithImpl<_OtherSpritesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtherSpritesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtherSpritesDto&&(identical(other.officialArtwork, officialArtwork) || other.officialArtwork == officialArtwork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,officialArtwork);
}

@override
String toString() {
    return 'OtherSpritesDto(officialArtwork: $officialArtwork)';
}


}

/// @nodoc
abstract mixin class _$OtherSpritesDtoCopyWith<$Res> implements $OtherSpritesDtoCopyWith<$Res> {
  factory _$OtherSpritesDtoCopyWith(_OtherSpritesDto value, $Res Function(_OtherSpritesDto) _then) = __$OtherSpritesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'official-artwork') ArtworkDto? officialArtwork
});


@override $ArtworkDtoCopyWith<$Res>? get officialArtwork;

}
/// @nodoc
class __$OtherSpritesDtoCopyWithImpl<$Res>
    implements _$OtherSpritesDtoCopyWith<$Res> {
  __$OtherSpritesDtoCopyWithImpl(this._self, this._then);

  final _OtherSpritesDto _self;
  final $Res Function(_OtherSpritesDto) _then;

/// Create a copy of OtherSpritesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? officialArtwork = freezed,}) {
  return _then(_OtherSpritesDto(
officialArtwork: freezed == officialArtwork ? _self.officialArtwork : officialArtwork // ignore: cast_nullable_to_non_nullable
as ArtworkDto?,
  ));
}

/// Create a copy of OtherSpritesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArtworkDtoCopyWith<$Res>? get officialArtwork {
    if (_self.officialArtwork == null) {
    return null;
  }

  return $ArtworkDtoCopyWith<$Res>(_self.officialArtwork!, (value) {
    return _then(_self.copyWith(officialArtwork: value));
  });
}
}


/// @nodoc
mixin _$ArtworkDto {

 String? get frontDefault;
/// Create a copy of ArtworkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArtworkDtoCopyWith<ArtworkDto> get copyWith => _$ArtworkDtoCopyWithImpl<ArtworkDto>(this as ArtworkDto, _$identity);

  /// Serializes this ArtworkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArtworkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArtworkDto&&(identical(other.frontDefault, _this.frontDefault) || other.frontDefault == _this.frontDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArtworkDto;
  return Object.hash(runtimeType,_this.frontDefault);
}

@override
String toString() {
  final _this = this as ArtworkDto;
  return 'ArtworkDto(frontDefault: ${_this.frontDefault})';
}


}

/// @nodoc
abstract mixin class $ArtworkDtoCopyWith<$Res>  {
  factory $ArtworkDtoCopyWith(ArtworkDto value, $Res Function(ArtworkDto) _then) = _$ArtworkDtoCopyWithImpl;
@useResult
$Res call({
 String? frontDefault
});




}
/// @nodoc
class _$ArtworkDtoCopyWithImpl<$Res>
    implements $ArtworkDtoCopyWith<$Res> {
  _$ArtworkDtoCopyWithImpl(this._self, this._then);

  final ArtworkDto _self;
  final $Res Function(ArtworkDto) _then;

/// Create a copy of ArtworkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontDefault = freezed,}) {
  return _then(ArtworkDto(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArtworkDto].
extension ArtworkDtoPatterns on ArtworkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArtworkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArtworkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArtworkDto value)  $default,){
final _that = this;
switch (_that) {
case _ArtworkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArtworkDto value)?  $default,){
final _that = this;
switch (_that) {
case _ArtworkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? frontDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArtworkDto() when $default != null:
return $default(_that.frontDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? frontDefault)  $default,) {final _that = this;
switch (_that) {
case _ArtworkDto():
return $default(_that.frontDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? frontDefault)?  $default,) {final _that = this;
switch (_that) {
case _ArtworkDto() when $default != null:
return $default(_that.frontDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArtworkDto implements ArtworkDto {
  const _ArtworkDto({this.frontDefault});
  factory _ArtworkDto.fromJson(Map<String, dynamic> json) => _$ArtworkDtoFromJson(json);

@override final  String? frontDefault;

/// Create a copy of ArtworkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArtworkDtoCopyWith<_ArtworkDto> get copyWith => __$ArtworkDtoCopyWithImpl<_ArtworkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArtworkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArtworkDto&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,frontDefault);
}

@override
String toString() {
    return 'ArtworkDto(frontDefault: $frontDefault)';
}


}

/// @nodoc
abstract mixin class _$ArtworkDtoCopyWith<$Res> implements $ArtworkDtoCopyWith<$Res> {
  factory _$ArtworkDtoCopyWith(_ArtworkDto value, $Res Function(_ArtworkDto) _then) = __$ArtworkDtoCopyWithImpl;
@override @useResult
$Res call({
 String? frontDefault
});




}
/// @nodoc
class __$ArtworkDtoCopyWithImpl<$Res>
    implements _$ArtworkDtoCopyWith<$Res> {
  __$ArtworkDtoCopyWithImpl(this._self, this._then);

  final _ArtworkDto _self;
  final $Res Function(_ArtworkDto) _then;

/// Create a copy of ArtworkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontDefault = freezed,}) {
  return _then(_ArtworkDto(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
