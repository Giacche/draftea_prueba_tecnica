import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/favorites_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Heart that reflects and toggles whether [pokemon] is a favorite.
class FavoriteButton extends StatelessWidget {
  const new({
    required this.pokemon,
    required this.color,
    this.size = 24,
    super.key,
  });

  final PokemonSummary pokemon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocSelector<FavoritesCubit, FavoritesState, bool>(
      selector: (state) => state.contains(pokemon.id),
      builder: (context, isFavorite) {
        return IconButton(
          tooltip: isFavorite ? l10n.removeFavorite : l10n.addFavorite,
          iconSize: size,
          padding: EdgeInsets.zero,
          constraints: BoxConstraints.tightFor(
            width: size + 12,
            height: size + 12,
          ),
          visualDensity: VisualDensity.compact,
          color: color,
          isSelected: isFavorite,
          icon: const Icon(Icons.favorite_border_rounded),
          selectedIcon: const Icon(Icons.favorite_rounded),
          onPressed: () => context.read<FavoritesCubit>().toggle(pokemon),
        );
      },
    );
  }
}
