import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/core/network/connectivity_service.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockGetPokemonPage extends Mock implements GetPokemonPage;

class _FakeConnectivity implements ConnectivityService {
  final controller = StreamController<bool>.broadcast();

  @override
  Stream<bool> get onlineChanges => controller.stream;
}

void main() {
  late _MockGetPokemonPage getPage;
  late _FakeConnectivity connectivity;
  late PokemonListCubit cubit;

  Result<Fetched<PokemonPage>> ok(PokemonPage page, {bool fromCache = false}) =>
      Success(Fetched(page, isFromCache: fromCache));

  void stubPage(int offset, Result<Fetched<PokemonPage>> result) {
    when(() => getPage(offset: offset, limit: 20))
        .thenAnswer((_) async => result);
  }

  setUp(() {
    getPage = _MockGetPokemonPage();
    connectivity = _FakeConnectivity();
    cubit = PokemonListCubit.withMinRefresh(
      getPage,
      connectivity,
      Duration.zero,
    );
  });

  tearDown(() => cubit.close());

  group('load', () {
    test('emits loading then success with the first page', () async {
      stubPage(0, ok(pageOf(summaries(1, 20))));

      final states = <PokemonListState>[];
      final sub = cubit.stream.listen(states.add);
      await cubit.load();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(states.map((s) => s.status), [
        PokemonListStatus.loading,
        PokemonListStatus.success,
      ]);
      expect(states.last.items, hasLength(20));
      expect(states.last.hasMore, isTrue);
      expect(states.last.isFromCache, isFalse);
    });

    test('emits failure when the first page fails', () async {
      stubPage(0, const Failed(NetworkFailure()));

      await cubit.load();

      expect(cubit.state.status, PokemonListStatus.failure);
      expect(cubit.state.failure, const NetworkFailure());
      expect(cubit.state.items, isEmpty);
    });

    test('flags data served from the cache', () async {
      stubPage(0, ok(pageOf(summaries(1, 20)), fromCache: true));

      await cubit.load();

      expect(cubit.state.isFromCache, isTrue);
    });

    test('does not request again once loaded', () async {
      stubPage(0, ok(pageOf(summaries(1, 20))));

      await cubit.load();
      await cubit.load();

      verify(() => getPage(offset: 0, limit: 20)).called(1);
    });

    test('retry recovers from a failure', () async {
      stubPage(0, const Failed(NetworkFailure()));
      await cubit.load();

      stubPage(0, ok(pageOf(summaries(1, 20))));
      await cubit.retry();

      expect(cubit.state.status, PokemonListStatus.success);
      expect(cubit.state.failure, isNull);
    });
  });

  group('loadMore', () {
    setUp(() async {
      stubPage(0, ok(pageOf(summaries(1, 20))));
      await cubit.load();
    });

    test('appends the next page using the current length as offset', () async {
      stubPage(20, ok(pageOf(summaries(21, 20))));

      await cubit.loadMore();

      expect(cubit.state.items, hasLength(40));
      expect(cubit.state.isLoadingMore, isFalse);
      verify(() => getPage(offset: 20, limit: 20)).called(1);
    });

    test('does not call twice while a request is in flight', () async {
      stubPage(20, ok(pageOf(summaries(21, 20))));

      await Future.wait([cubit.loadMore(), cubit.loadMore()]);

      verify(() => getPage(offset: 20, limit: 20)).called(1);
    });

    test('keeps the items and exposes the error when it fails', () async {
      stubPage(20, const Failed(NetworkFailure()));

      await cubit.loadMore();

      expect(cubit.state.status, PokemonListStatus.success);
      expect(cubit.state.items, hasLength(20));
      expect(cubit.state.loadMoreFailure, const NetworkFailure());
      expect(cubit.state.isLoadingMore, isFalse);
    });

    test('skips duplicated ids', () async {
      stubPage(20, ok(pageOf(summaries(15, 10))));

      await cubit.loadMore();

      expect(cubit.state.items.map((e) => e.id).toSet(), hasLength(24));
    });

    test('does nothing when there are no more pages', () async {
      stubPage(20, ok(pageOf(summaries(21, 5), hasMore: false)));
      await cubit.loadMore();
      clearInteractions(getPage);

      await cubit.loadMore();

      verifyNever(
        () => getPage(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
        ),
      );
    });

    test('clears the load more error on the next successful page', () async {
      stubPage(20, const Failed(NetworkFailure()));
      await cubit.loadMore();

      stubPage(20, ok(pageOf(summaries(21, 20))));
      await cubit.loadMore();

      expect(cubit.state.loadMoreFailure, isNull);
    });
  });

  group('refresh', () {
    test('replaces the items with the fresh first page', () async {
      stubPage(0, ok(pageOf(summaries(1, 20)), fromCache: true));
      await cubit.load();

      stubPage(0, ok(pageOf(summaries(101, 20))));
      await cubit.refresh();

      expect(cubit.state.items.first.id, 101);
      expect(cubit.state.isFromCache, isFalse);
    });

    test(
      'marks the state as refreshing while the request is in flight',
      () async {
        stubPage(0, ok(pageOf(summaries(1, 20))));
        await cubit.load();

        final completer = Completer<Result<Fetched<PokemonPage>>>();
        when(() => getPage(offset: 0, limit: 20))
            .thenAnswer((_) => completer.future);

        final future = cubit.refresh();
        expect(cubit.state.isRefreshing, isTrue);
        expect(cubit.state.items, hasLength(20));

        completer.complete(ok(pageOf(summaries(101, 20))));
        await future;

        expect(cubit.state.isRefreshing, isFalse);
        expect(cubit.state.items.first.id, 101);
      },
    );

    test('keeps the refreshing state for the minimum duration', () async {
      cubit = PokemonListCubit.withMinRefresh(
        getPage,
        connectivity,
        const Duration(milliseconds: 200),
      );
      stubPage(0, ok(pageOf(summaries(1, 20))));
      await cubit.load();

      stubPage(0, ok(pageOf(summaries(101, 20))));
      final future = cubit.refresh();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(cubit.state.isRefreshing, isTrue, reason: 'response was instant');

      await future;
      expect(cubit.state.isRefreshing, isFalse);
      expect(cubit.state.items.first.id, 101);
    });

    test(
      'stops refreshing and keeps the items when the refresh fails',
      () async {
        stubPage(0, ok(pageOf(summaries(1, 20))));
        await cubit.load();

        stubPage(0, const Failed(NetworkFailure()));
        await cubit.refresh();

        expect(cubit.state.isRefreshing, isFalse);
        expect(cubit.state.items, hasLength(20));
      },
    );

    test('keeps the items when the refresh fails', () async {
      stubPage(0, ok(pageOf(summaries(1, 20))));
      await cubit.load();

      stubPage(0, const Failed(NetworkFailure()));
      await cubit.refresh();

      expect(cubit.state.items, hasLength(20));
      expect(cubit.state.loadMoreFailure, const NetworkFailure());
    });
  });

  test('does not emit after being closed', () async {
    stubPage(0, ok(pageOf(summaries(1, 20))));

    final future = cubit.load();
    await cubit.close();

    await expectLater(future, completes);
  });

  group('connection restored', () {
    Future<void> reconnect() async {
      connectivity.controller.add(true);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
    }

    test('retries a failed first page', () async {
      stubPage(0, const Failed(NetworkFailure()));
      await cubit.load();
      expect(cubit.state.status, PokemonListStatus.failure);

      stubPage(0, ok(pageOf(summaries(1, 20))));
      await reconnect();

      expect(cubit.state.status, PokemonListStatus.success);
      expect(cubit.state.items, hasLength(20));
    });

    test('refreshes data that was served from the cache', () async {
      stubPage(0, ok(pageOf(summaries(1, 20)), fromCache: true));
      await cubit.load();
      expect(cubit.state.isFromCache, isTrue);

      stubPage(0, ok(pageOf(summaries(1, 20))));
      await reconnect();

      expect(cubit.state.isFromCache, isFalse);
    });

    test('does nothing when the data is already fresh', () async {
      stubPage(0, ok(pageOf(summaries(1, 20))));
      await cubit.load();

      await reconnect();

      verify(() => getPage(offset: 0, limit: 20)).called(1);
    });

    test('ignores the connection being lost', () async {
      stubPage(0, ok(pageOf(summaries(1, 20)), fromCache: true));
      await cubit.load();

      connectivity.controller.add(false);
      await Future<void>.delayed(Duration.zero);

      verify(() => getPage(offset: 0, limit: 20)).called(1);
    });
  });
}
