// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonDetailState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PokemonDetailState()';
}


}

/// @nodoc
class $PokemonDetailStateCopyWith<$Res>  {
$PokemonDetailStateCopyWith(PokemonDetailState _, $Res Function(PokemonDetailState) __);
}


/// Adds pattern-matching-related methods to [PokemonDetailState].
extension PokemonDetailStatePatterns on PokemonDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PokemonDetailLoading value)?  loading,TResult Function( PokemonDetailSuccess value)?  success,TResult Function( PokemonDetailFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PokemonDetailLoading() when loading != null:
return loading(_that);case PokemonDetailSuccess() when success != null:
return success(_that);case PokemonDetailFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PokemonDetailLoading value)  loading,required TResult Function( PokemonDetailSuccess value)  success,required TResult Function( PokemonDetailFailure value)  failure,}){
final _that = this;
switch (_that) {
case PokemonDetailLoading():
return loading(_that);case PokemonDetailSuccess():
return success(_that);case PokemonDetailFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PokemonDetailLoading value)?  loading,TResult? Function( PokemonDetailSuccess value)?  success,TResult? Function( PokemonDetailFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PokemonDetailLoading() when loading != null:
return loading(_that);case PokemonDetailSuccess() when success != null:
return success(_that);case PokemonDetailFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( PokemonDetail detail,  bool isFromCache)?  success,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PokemonDetailLoading() when loading != null:
return loading();case PokemonDetailSuccess() when success != null:
return success(_that.detail,_that.isFromCache);case PokemonDetailFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( PokemonDetail detail,  bool isFromCache)  success,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case PokemonDetailLoading():
return loading();case PokemonDetailSuccess():
return success(_that.detail,_that.isFromCache);case PokemonDetailFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( PokemonDetail detail,  bool isFromCache)?  success,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case PokemonDetailLoading() when loading != null:
return loading();case PokemonDetailSuccess() when success != null:
return success(_that.detail,_that.isFromCache);case PokemonDetailFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PokemonDetailLoading implements PokemonDetailState {
  const PokemonDetailLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PokemonDetailState.loading()';
}


}




/// @nodoc


class PokemonDetailSuccess implements PokemonDetailState {
  const PokemonDetailSuccess({required this.detail, this.isFromCache = false});
  

 final  PokemonDetail detail;
@JsonKey() final  bool isFromCache;

/// Create a copy of PokemonDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonDetailSuccessCopyWith<PokemonDetailSuccess> get copyWith => _$PokemonDetailSuccessCopyWithImpl<PokemonDetailSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailSuccess&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}


@override
int get hashCode {
    return Object.hash(runtimeType,detail,isFromCache);
}

@override
String toString() {
    return 'PokemonDetailState.success(detail: $detail, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class $PokemonDetailSuccessCopyWith<$Res> implements $PokemonDetailStateCopyWith<$Res> {
  factory $PokemonDetailSuccessCopyWith(PokemonDetailSuccess value, $Res Function(PokemonDetailSuccess) _then) = _$PokemonDetailSuccessCopyWithImpl;
@useResult
$Res call({
 PokemonDetail detail, bool isFromCache
});




}
/// @nodoc
class _$PokemonDetailSuccessCopyWithImpl<$Res>
    implements $PokemonDetailSuccessCopyWith<$Res> {
  _$PokemonDetailSuccessCopyWithImpl(this._self, this._then);

  final PokemonDetailSuccess _self;
  final $Res Function(PokemonDetailSuccess) _then;

/// Create a copy of PokemonDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? detail = null,Object? isFromCache = null,}) {
  return _then(PokemonDetailSuccess(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as PokemonDetail,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PokemonDetailFailure implements PokemonDetailState {
  const PokemonDetailFailure(this.failure);
  

 final  Failure failure;

/// Create a copy of PokemonDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonDetailFailureCopyWith<PokemonDetailFailure> get copyWith => _$PokemonDetailFailureCopyWithImpl<PokemonDetailFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PokemonDetailState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PokemonDetailFailureCopyWith<$Res> implements $PokemonDetailStateCopyWith<$Res> {
  factory $PokemonDetailFailureCopyWith(PokemonDetailFailure value, $Res Function(PokemonDetailFailure) _then) = _$PokemonDetailFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$PokemonDetailFailureCopyWithImpl<$Res>
    implements $PokemonDetailFailureCopyWith<$Res> {
  _$PokemonDetailFailureCopyWithImpl(this._self, this._then);

  final PokemonDetailFailure _self;
  final $Res Function(PokemonDetailFailure) _then;

/// Create a copy of PokemonDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PokemonDetailFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
