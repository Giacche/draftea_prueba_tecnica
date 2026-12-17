import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_filter.dart';

import '../../../helpers/pokemon_mocks.dart';

void main() {
  final all = [bulbasaurSummary, pikachuSummary];

  test('returns everything for an empty query', () {
    expect(PokemonFilter.apply(all), all);
    expect(PokemonFilter.apply(all, query: '  '), all);
  });

  test('matches names case-insensitively', () {
    expect(PokemonFilter.apply(all, query: 'PIKA'), [pikachuSummary]);
    expect(PokemonFilter.apply(all, query: 'zzz'), isEmpty);
  });

  test('matches numbers with or without # and leading zeros', () {
    expect(PokemonFilter.apply(all, query: '25'), [pikachuSummary]);
    expect(PokemonFilter.apply(all, query: '#025'), [pikachuSummary]);
    expect(PokemonFilter.apply(all, query: '001'), [bulbasaurSummary]);
  });

  test('restricts to the given ids', () {
    expect(PokemonFilter.apply(all, ids: {1}), [bulbasaurSummary]);
    expect(PokemonFilter.apply(all, query: 'pika', ids: {1}), isEmpty);
  });
}
