import 'package:equatable/equatable.dart';

/// Data plus where it came from.
class Fetched<T> extends Equatable {
  const Fetched(this.data, {this.isFromCache = false});

  final T data;

  /// True only when the remote call failed and cached data was served instead.
  final bool isFromCache;

  @override
  List<Object?> get props => [data, isFromCache];
}
