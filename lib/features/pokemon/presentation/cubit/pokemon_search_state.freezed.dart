// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonSearchState {

 String get query; String? get type; bool get favoritesOnly; PokemonSearchStatus get status; List<PokemonSummary> get results; bool get isFromCache; Failure? get failure;
/// Create a copy of PokemonSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonSearchStateCopyWith<PokemonSearchState> get copyWith => _$PokemonSearchStateCopyWithImpl<PokemonSearchState>(this as PokemonSearchState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PokemonSearchState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSearchState&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.favoritesOnly, _this.favoritesOnly) || other.favoritesOnly == _this.favoritesOnly)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.results, _this.results)&&(identical(other.isFromCache, _this.isFromCache) || other.isFromCache == _this.isFromCache)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as PokemonSearchState;
  return Object.hash(runtimeType,_this.query,_this.type,_this.favoritesOnly,_this.status,const DeepCollectionEquality().hash(_this.results),_this.isFromCache,_this.failure);
}

@override
String toString() {
  final _this = this as PokemonSearchState;
  return 'PokemonSearchState(query: ${_this.query}, type: ${_this.type}, favoritesOnly: ${_this.favoritesOnly}, status: ${_this.status}, results: ${_this.results}, isFromCache: ${_this.isFromCache}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $PokemonSearchStateCopyWith<$Res>  {
  factory $PokemonSearchStateCopyWith(PokemonSearchState value, $Res Function(PokemonSearchState) _then) = _$PokemonSearchStateCopyWithImpl;
@useResult
$Res call({
 String query, String? type, bool favoritesOnly, PokemonSearchStatus status, List<PokemonSummary> results, bool isFromCache, Failure? failure
});




}
/// @nodoc
class _$PokemonSearchStateCopyWithImpl<$Res>
    implements $PokemonSearchStateCopyWith<$Res> {
  _$PokemonSearchStateCopyWithImpl(this._self, this._then);

  final PokemonSearchState _self;
  final $Res Function(PokemonSearchState) _then;

/// Create a copy of PokemonSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? type = freezed,Object? favoritesOnly = null,Object? status = null,Object? results = null,Object? isFromCache = null,Object? failure = freezed,}) {
  return _then(PokemonSearchState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,favoritesOnly: null == favoritesOnly ? _self.favoritesOnly : favoritesOnly // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PokemonSearchStatus,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<PokemonSummary>,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonSearchState].
extension PokemonSearchStatePatterns on PokemonSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonSearchState value)  $default,){
final _that = this;
switch (_that) {
case _PokemonSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  String? type,  bool favoritesOnly,  PokemonSearchStatus status,  List<PokemonSummary> results,  bool isFromCache,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonSearchState() when $default != null:
return $default(_that.query,_that.type,_that.favoritesOnly,_that.status,_that.results,_that.isFromCache,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  String? type,  bool favoritesOnly,  PokemonSearchStatus status,  List<PokemonSummary> results,  bool isFromCache,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _PokemonSearchState():
return $default(_that.query,_that.type,_that.favoritesOnly,_that.status,_that.results,_that.isFromCache,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  String? type,  bool favoritesOnly,  PokemonSearchStatus status,  List<PokemonSummary> results,  bool isFromCache,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _PokemonSearchState() when $default != null:
return $default(_that.query,_that.type,_that.favoritesOnly,_that.status,_that.results,_that.isFromCache,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _PokemonSearchState extends PokemonSearchState {
  const _PokemonSearchState({this.query = '', this.type, this.favoritesOnly = false, this.status = PokemonSearchStatus.idle,  List<PokemonSummary> results = const [], this.isFromCache = false, this.failure}): _results = results,super._();
  

@override@JsonKey() final  String query;
@override final  String? type;
@override@JsonKey() final  bool favoritesOnly;
@override@JsonKey() final  PokemonSearchStatus status;
 final  List<PokemonSummary> _results;
@override@JsonKey() List<PokemonSummary> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override@JsonKey() final  bool isFromCache;
@override final  Failure? failure;

/// Create a copy of PokemonSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonSearchStateCopyWith<_PokemonSearchState> get copyWith => __$PokemonSearchStateCopyWithImpl<_PokemonSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSearchState&&(identical(other.query, query) || other.query == query)&&(identical(other.type, type) || other.type == type)&&(identical(other.favoritesOnly, favoritesOnly) || other.favoritesOnly == favoritesOnly)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.results, _results)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,type,favoritesOnly,status,const DeepCollectionEquality().hash(_results),isFromCache,failure);
}

@override
String toString() {
    return 'PokemonSearchState(query: $query, type: $type, favoritesOnly: $favoritesOnly, status: $status, results: $results, isFromCache: $isFromCache, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$PokemonSearchStateCopyWith<$Res> implements $PokemonSearchStateCopyWith<$Res> {
  factory _$PokemonSearchStateCopyWith(_PokemonSearchState value, $Res Function(_PokemonSearchState) _then) = __$PokemonSearchStateCopyWithImpl;
@override @useResult
$Res call({
 String query, String? type, bool favoritesOnly, PokemonSearchStatus status, List<PokemonSummary> results, bool isFromCache, Failure? failure
});




}
/// @nodoc
class __$PokemonSearchStateCopyWithImpl<$Res>
    implements _$PokemonSearchStateCopyWith<$Res> {
  __$PokemonSearchStateCopyWithImpl(this._self, this._then);

  final _PokemonSearchState _self;
  final $Res Function(_PokemonSearchState) _then;

/// Create a copy of PokemonSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? type = freezed,Object? favoritesOnly = null,Object? status = null,Object? results = null,Object? isFromCache = null,Object? failure = freezed,}) {
  return _then(_PokemonSearchState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,favoritesOnly: null == favoritesOnly ? _self.favoritesOnly : favoritesOnly // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PokemonSearchStatus,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<PokemonSummary>,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
