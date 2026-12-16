import 'package:equatable/equatable.dart';

/// Errors the domain and presentation layers reason about.
sealed class Failure extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class NetworkFailure extends Failure {
  const new();
}

final class ServerFailure extends Failure {
  const new({this.statusCode});

  final int? statusCode;

  @override
  List<Object?> get props => [statusCode];
}

final class NotFoundFailure extends Failure {
  const new();
}

final class CacheFailure extends Failure {
  const new();
}

final class UnknownFailure extends Failure {
  const new();
}
