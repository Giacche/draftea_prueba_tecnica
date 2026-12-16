import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/skeleton.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_grid.dart';

class PokemonGridSkeleton extends StatelessWidget {
  const PokemonGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      gridDelegate: pokemonGridDelegate,
      itemCount: 12,
      itemBuilder: (context, index) => const SkeletonBox(
        borderRadius: AppRadius.borderMd,
      ),
    );
  }
}
