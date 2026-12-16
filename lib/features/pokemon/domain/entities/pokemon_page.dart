import 'package:equatable/equatable.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

class PokemonPage extends Equatable {
  const PokemonPage({
    required this.items,
    required this.hasMore,
    this.totalCount,
  });

  final List<PokemonSummary> items;
  final bool hasMore;
  final int? totalCount;

  @override
  List<Object?> get props => [items, hasMore, totalCount];
}
