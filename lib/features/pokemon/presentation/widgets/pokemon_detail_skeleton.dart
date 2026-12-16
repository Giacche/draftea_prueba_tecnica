import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/skeleton.dart';

class PokemonDetailSkeleton extends StatelessWidget {
  const PokemonDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 220,
            width: double.infinity,
            child: SkeletonBox(borderRadius: AppRadius.borderLg),
          ),
          SizedBox(height: AppSpacing.lg),
          SkeletonBox(width: 80, height: 16),
          SizedBox(height: AppSpacing.sm),
          SkeletonBox(width: 200, height: 32),
          SizedBox(height: AppSpacing.lg),
          SkeletonBox(width: double.infinity, height: 16),
          SizedBox(height: AppSpacing.sm),
          SkeletonBox(width: double.infinity, height: 16),
          SizedBox(height: AppSpacing.sm),
          SkeletonBox(width: double.infinity, height: 16),
        ],
      ),
    );
  }
}
