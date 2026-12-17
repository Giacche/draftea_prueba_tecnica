// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_species_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonSpeciesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSpeciesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PokemonSpeciesState()';
}


}

/// @nodoc
class $PokemonSpeciesStateCopyWith<$Res>  {
$PokemonSpeciesStateCopyWith(PokemonSpeciesState _, $Res Function(PokemonSpeciesState) __);
}


/// Adds pattern-matching-related methods to [PokemonSpeciesState].
extension PokemonSpeciesStatePatterns on PokemonSpeciesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PokemonSpeciesLoading value)?  loading,TResult Function( PokemonSpeciesSuccess value)?  success,TResult Function( PokemonSpeciesFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PokemonSpeciesLoading() when loading != null:
return loading(_that);case PokemonSpeciesSuccess() when success != null:
return success(_that);case PokemonSpeciesFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PokemonSpeciesLoading value)  loading,required TResult Function( PokemonSpeciesSuccess value)  success,required TResult Function( PokemonSpeciesFailure value)  failure,}){
final _that = this;
switch (_that) {
case PokemonSpeciesLoading():
return loading(_that);case PokemonSpeciesSuccess():
return success(_that);case PokemonSpeciesFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PokemonSpeciesLoading value)?  loading,TResult? Function( PokemonSpeciesSuccess value)?  success,TResult? Function( PokemonSpeciesFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PokemonSpeciesLoading() when loading != null:
return loading(_that);case PokemonSpeciesSuccess() when success != null:
return success(_that);case PokemonSpeciesFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( PokemonSpecies species,  bool isFromCache)?  success,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PokemonSpeciesLoading() when loading != null:
return loading();case PokemonSpeciesSuccess() when success != null:
return success(_that.species,_that.isFromCache);case PokemonSpeciesFailure() when failure != null:
return failure(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( PokemonSpecies species,  bool isFromCache)  success,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case PokemonSpeciesLoading():
return loading();case PokemonSpeciesSuccess():
return success(_that.species,_that.isFromCache);case PokemonSpeciesFailure():
return failure(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( PokemonSpecies species,  bool isFromCache)?  success,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case PokemonSpeciesLoading() when loading != null:
return loading();case PokemonSpeciesSuccess() when success != null:
return success(_that.species,_that.isFromCache);case PokemonSpeciesFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PokemonSpeciesLoading implements PokemonSpeciesState {
  const PokemonSpeciesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSpeciesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PokemonSpeciesState.loading()';
}


}




/// @nodoc


class PokemonSpeciesSuccess implements PokemonSpeciesState {
  const PokemonSpeciesSuccess({required this.species, this.isFromCache = false});
  

 final  PokemonSpecies species;
@JsonKey() final  bool isFromCache;

/// Create a copy of PokemonSpeciesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonSpeciesSuccessCopyWith<PokemonSpeciesSuccess> get copyWith => _$PokemonSpeciesSuccessCopyWithImpl<PokemonSpeciesSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSpeciesSuccess&&(identical(other.species, species) || other.species == species)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}


@override
int get hashCode {
    return Object.hash(runtimeType,species,isFromCache);
}

@override
String toString() {
    return 'PokemonSpeciesState.success(species: $species, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class $PokemonSpeciesSuccessCopyWith<$Res> implements $PokemonSpeciesStateCopyWith<$Res> {
  factory $PokemonSpeciesSuccessCopyWith(PokemonSpeciesSuccess value, $Res Function(PokemonSpeciesSuccess) _then) = _$PokemonSpeciesSuccessCopyWithImpl;
@useResult
$Res call({
 PokemonSpecies species, bool isFromCache
});




}
/// @nodoc
class _$PokemonSpeciesSuccessCopyWithImpl<$Res>
    implements $PokemonSpeciesSuccessCopyWith<$Res> {
  _$PokemonSpeciesSuccessCopyWithImpl(this._self, this._then);

  final PokemonSpeciesSuccess _self;
  final $Res Function(PokemonSpeciesSuccess) _then;

/// Create a copy of PokemonSpeciesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? species = null,Object? isFromCache = null,}) {
  return _then(PokemonSpeciesSuccess(
species: null == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as PokemonSpecies,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PokemonSpeciesFailure implements PokemonSpeciesState {
  const PokemonSpeciesFailure(this.failure);
  

 final  Failure failure;

/// Create a copy of PokemonSpeciesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonSpeciesFailureCopyWith<PokemonSpeciesFailure> get copyWith => _$PokemonSpeciesFailureCopyWithImpl<PokemonSpeciesFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSpeciesFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PokemonSpeciesState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PokemonSpeciesFailureCopyWith<$Res> implements $PokemonSpeciesStateCopyWith<$Res> {
  factory $PokemonSpeciesFailureCopyWith(PokemonSpeciesFailure value, $Res Function(PokemonSpeciesFailure) _then) = _$PokemonSpeciesFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$PokemonSpeciesFailureCopyWithImpl<$Res>
    implements $PokemonSpeciesFailureCopyWith<$Res> {
  _$PokemonSpeciesFailureCopyWithImpl(this._self, this._then);

  final PokemonSpeciesFailure _self;
  final $Res Function(PokemonSpeciesFailure) _then;

/// Create a copy of PokemonSpeciesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PokemonSpeciesFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
