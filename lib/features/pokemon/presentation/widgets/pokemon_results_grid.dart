import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_card.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_grid.dart';

/// Search and filter results: everything is local, so no pagination.
class PokemonResultsGrid extends StatelessWidget {
  const new({
    required this.items,
    required this.onSelect,
    this.selectedId,
    super.key,
  });

  final List<PokemonSummary> items;
  final ValueChanged<int> onSelect;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: const PageStorageKey<String>('pokemon-results'),
      padding: const EdgeInsets.all(AppSpacing.md),
      gridDelegate: pokemonGridDelegate,
      itemCount: items.length,
      itemBuilder: (context, index) {
        final pokemon = items[index];
        return PokemonCard(
          key: ValueKey(pokemon.id),
          pokemon: pokemon,
          isSelected: pokemon.id == selectedId,
          onTap: () => onSelect(pokemon.id),
        );
      },
    );
  }
}
