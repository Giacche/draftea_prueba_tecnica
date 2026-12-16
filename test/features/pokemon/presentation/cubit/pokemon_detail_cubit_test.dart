import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockGetPokemonDetail extends Mock implements GetPokemonDetail {}

void main() {
  late _MockGetPokemonDetail getDetail;
  late PokemonDetailCubit cubit;

  setUp(() {
    getDetail = _MockGetPokemonDetail();
    cubit = PokemonDetailCubit(getDetail);
  });

  tearDown(() => cubit.close());

  test('starts loading', () {
    expect(cubit.state, const PokemonDetailState.loading());
  });

  test('emits loading then success', () async {
    when(
      () => getDetail(25),
    ).thenAnswer((_) async => const Success(Fetched(pikachuDetail)));

    final expectation = expectLater(
      cubit.stream,
      emitsInOrder([
        const PokemonDetailState.loading(),
        const PokemonDetailState.success(detail: pikachuDetail),
      ]),
    );
    await cubit.load(25);
    await expectation;
  });

  test('exposes that the detail came from the cache', () async {
    when(() => getDetail(25)).thenAnswer(
      (_) async => const Success(
        Fetched<PokemonDetail>(pikachuDetail, isFromCache: true),
      ),
    );

    await cubit.load(25);

    expect(
      cubit.state,
      const PokemonDetailState.success(
        detail: pikachuDetail,
        isFromCache: true,
      ),
    );
  });

  test('emits failure and can retry successfully', () async {
    when(
      () => getDetail(25),
    ).thenAnswer((_) async => const Failed(NotFoundFailure()));
    await cubit.load(25);
    expect(cubit.state, const PokemonDetailState.failure(NotFoundFailure()));

    when(
      () => getDetail(25),
    ).thenAnswer((_) async => const Success(Fetched(pikachuDetail)));
    await cubit.load(25);
    expect(cubit.state, isA<PokemonDetailSuccess>());
  });
}
