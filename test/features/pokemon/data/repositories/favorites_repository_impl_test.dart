import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/favorites_local_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/favorites_repository_impl.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockLocal extends Mock implements FavoritesLocalDataSource;

class _MockReporter extends Mock implements ErrorReporter;

void main() {
  late _MockLocal local;
  late _MockReporter reporter;
  late FavoritesRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(pikachuSummary));

  setUp(() {
    local = _MockLocal();
    reporter = _MockReporter();
    repository = FavoritesRepositoryImpl(local, reporter);
    when(() => local.add(any())).thenAnswer((_) async {});
    when(() => local.remove(any())).thenAnswer((_) async {});
  });

  test('adds a Pokémon that is not a favorite yet', () async {
    when(() => local.contains(25)).thenAnswer((_) async => false);

    await repository.toggle(pikachuSummary);

    verify(() => local.add(pikachuSummary)).called(1);
    verifyNever(() => local.remove(any()));
  });

  test('removes a Pokémon that already is a favorite', () async {
    when(() => local.contains(25)).thenAnswer((_) async => true);

    await repository.toggle(pikachuSummary);

    verify(() => local.remove(25)).called(1);
  });

  test('reports a storage error instead of throwing', () async {
    when(() => local.contains(25)).thenThrow(const CacheException());

    await repository.toggle(pikachuSummary);

    verify(() => reporter.report(any(), any(), any())).called(1);
  });
}
