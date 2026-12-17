// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonListState {

 PokemonListStatus get status; List<PokemonSummary> get items; bool get hasMore; bool get isLoadingMore;/// True while the first page is requested again (pull to refresh or the
/// offline banner retry). The previous items are kept in the state.
 bool get isRefreshing;/// True when the last page came from the local cache (offline).
 bool get isFromCache;/// Set when the first page failed and there is nothing to show.
 Failure? get failure;/// Set when a later page failed; items are preserved and the footer
/// offers to request that same page again.
 Failure? get loadMoreFailure;/// Set when refreshing the first page failed; items are preserved and a
/// notice offers to refresh again.
 Failure? get refreshFailure;
/// Create a copy of PokemonListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonListStateCopyWith<PokemonListState> get copyWith => _$PokemonListStateCopyWithImpl<PokemonListState>(this as PokemonListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PokemonListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonListState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.isFromCache, _this.isFromCache) || other.isFromCache == _this.isFromCache)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.loadMoreFailure, _this.loadMoreFailure) || other.loadMoreFailure == _this.loadMoreFailure)&&(identical(other.refreshFailure, _this.refreshFailure) || other.refreshFailure == _this.refreshFailure));
}


@override
int get hashCode {
  final _this = this as PokemonListState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.items),_this.hasMore,_this.isLoadingMore,_this.isRefreshing,_this.isFromCache,_this.failure,_this.loadMoreFailure,_this.refreshFailure);
}

@override
String toString() {
  final _this = this as PokemonListState;
  return 'PokemonListState(status: ${_this.status}, items: ${_this.items}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore}, isRefreshing: ${_this.isRefreshing}, isFromCache: ${_this.isFromCache}, failure: ${_this.failure}, loadMoreFailure: ${_this.loadMoreFailure}, refreshFailure: ${_this.refreshFailure})';
}


}

/// @nodoc
abstract mixin class $PokemonListStateCopyWith<$Res>  {
  factory $PokemonListStateCopyWith(PokemonListState value, $Res Function(PokemonListState) _then) = _$PokemonListStateCopyWithImpl;
@useResult
$Res call({
 PokemonListStatus status, List<PokemonSummary> items, bool hasMore, bool isLoadingMore, bool isRefreshing, bool isFromCache, Failure? failure, Failure? loadMoreFailure, Failure? refreshFailure
});




}
/// @nodoc
class _$PokemonListStateCopyWithImpl<$Res>
    implements $PokemonListStateCopyWith<$Res> {
  _$PokemonListStateCopyWithImpl(this._self, this._then);

  final PokemonListState _self;
  final $Res Function(PokemonListState) _then;

/// Create a copy of PokemonListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? hasMore = null,Object? isLoadingMore = null,Object? isRefreshing = null,Object? isFromCache = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? refreshFailure = freezed,}) {
  return _then(PokemonListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PokemonListStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PokemonSummary>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonListState].
extension PokemonListStatePatterns on PokemonListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonListState value)  $default,){
final _that = this;
switch (_that) {
case _PokemonListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonListState value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PokemonListStatus status,  List<PokemonSummary> items,  bool hasMore,  bool isLoadingMore,  bool isRefreshing,  bool isFromCache,  Failure? failure,  Failure? loadMoreFailure,  Failure? refreshFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonListState() when $default != null:
return $default(_that.status,_that.items,_that.hasMore,_that.isLoadingMore,_that.isRefreshing,_that.isFromCache,_that.failure,_that.loadMoreFailure,_that.refreshFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PokemonListStatus status,  List<PokemonSummary> items,  bool hasMore,  bool isLoadingMore,  bool isRefreshing,  bool isFromCache,  Failure? failure,  Failure? loadMoreFailure,  Failure? refreshFailure)  $default,) {final _that = this;
switch (_that) {
case _PokemonListState():
return $default(_that.status,_that.items,_that.hasMore,_that.isLoadingMore,_that.isRefreshing,_that.isFromCache,_that.failure,_that.loadMoreFailure,_that.refreshFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PokemonListStatus status,  List<PokemonSummary> items,  bool hasMore,  bool isLoadingMore,  bool isRefreshing,  bool isFromCache,  Failure? failure,  Failure? loadMoreFailure,  Failure? refreshFailure)?  $default,) {final _that = this;
switch (_that) {
case _PokemonListState() when $default != null:
return $default(_that.status,_that.items,_that.hasMore,_that.isLoadingMore,_that.isRefreshing,_that.isFromCache,_that.failure,_that.loadMoreFailure,_that.refreshFailure);case _:
  return null;

}
}

}

/// @nodoc


class _PokemonListState implements PokemonListState {
  const _PokemonListState({this.status = PokemonListStatus.initial,  List<PokemonSummary> items = const [], this.hasMore = false, this.isLoadingMore = false, this.isRefreshing = false, this.isFromCache = false, this.failure, this.loadMoreFailure, this.refreshFailure}): _items = items;
  

@override@JsonKey() final  PokemonListStatus status;
 final  List<PokemonSummary> _items;
@override@JsonKey() List<PokemonSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
/// True while the first page is requested again (pull to refresh or the
/// offline banner retry). The previous items are kept in the state.
@override@JsonKey() final  bool isRefreshing;
/// True when the last page came from the local cache (offline).
@override@JsonKey() final  bool isFromCache;
/// Set when the first page failed and there is nothing to show.
@override final  Failure? failure;
/// Set when a later page failed; items are preserved and the footer
/// offers to request that same page again.
@override final  Failure? loadMoreFailure;
/// Set when refreshing the first page failed; items are preserved and a
/// notice offers to refresh again.
@override final  Failure? refreshFailure;

/// Create a copy of PokemonListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonListStateCopyWith<_PokemonListState> get copyWith => __$PokemonListStateCopyWithImpl<_PokemonListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),hasMore,isLoadingMore,isRefreshing,isFromCache,failure,loadMoreFailure,refreshFailure);
}

@override
String toString() {
    return 'PokemonListState(status: $status, items: $items, hasMore: $hasMore, isLoadingMore: $isLoadingMore, isRefreshing: $isRefreshing, isFromCache: $isFromCache, failure: $failure, loadMoreFailure: $loadMoreFailure, refreshFailure: $refreshFailure)';
}


}

/// @nodoc
abstract mixin class _$PokemonListStateCopyWith<$Res> implements $PokemonListStateCopyWith<$Res> {
  factory _$PokemonListStateCopyWith(_PokemonListState value, $Res Function(_PokemonListState) _then) = __$PokemonListStateCopyWithImpl;
@override @useResult
$Res call({
 PokemonListStatus status, List<PokemonSummary> items, bool hasMore, bool isLoadingMore, bool isRefreshing, bool isFromCache, Failure? failure, Failure? loadMoreFailure, Failure? refreshFailure
});




}
/// @nodoc
class __$PokemonListStateCopyWithImpl<$Res>
    implements _$PokemonListStateCopyWith<$Res> {
  __$PokemonListStateCopyWithImpl(this._self, this._then);

  final _PokemonListState _self;
  final $Res Function(_PokemonListState) _then;

/// Create a copy of PokemonListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? hasMore = null,Object? isLoadingMore = null,Object? isRefreshing = null,Object? isFromCache = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? refreshFailure = freezed,}) {
  return _then(_PokemonListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PokemonListStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PokemonSummary>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
