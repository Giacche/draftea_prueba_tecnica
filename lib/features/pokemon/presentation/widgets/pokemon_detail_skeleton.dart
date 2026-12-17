import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/skeleton.dart';

class PokemonDetailSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 260,
            width: double.infinity,
            child: SkeletonBox(borderRadius: AppRadius.borderLg),
          ),
          SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 64,
                  child: SkeletonBox(borderRadius: AppRadius.borderLg),
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: SizedBox(
                  height: 64,
                  child: SkeletonBox(borderRadius: AppRadius.borderLg),
                ),
              ),
            ],
          ),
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
