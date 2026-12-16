import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_image.dart';

class PokemonCard extends StatelessWidget {
  const PokemonCard({
    required this.pokemon,
    required this.onTap,
    this.isSelected = false,
    super.key,
  });

  final PokemonSummary pokemon;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final name = formatName(pokemon.name);

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$name, ${formatNumber(pokemon.id)}',
      excludeSemantics: true,
      child: Card(
        color: isSelected
            ? scheme.primaryContainer
            : scheme.surfaceContainerHighest,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.borderMd,
          side: isSelected
              ? BorderSide(color: scheme.primary, width: 2)
              : BorderSide.none,
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              children: [
                Expanded(
                  child: PokemonImage(url: pokemon.imageUrl),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  formatNumber(pokemon.id),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
