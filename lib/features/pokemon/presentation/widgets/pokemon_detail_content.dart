import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_image.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/stat_bar.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/type_chip.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Two layouts: stacked on narrow widths, image beside data when there is
/// room (landscape phones, tablets, desktop).
class PokemonDetailContent extends StatelessWidget {
  const PokemonDetailContent({required this.detail, super.key});

  static const _sideBySideMinWidth = 600.0;
  static const _maxContentWidth = 960.0;

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sideBySide = constraints.maxWidth >= _sideBySideMinWidth;
        final hero = _HeroImage(detail: detail);
        final info = _Info(detail: detail);

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: sideBySide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: hero,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: info,
                        ),
                      ),
                    ],
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      children: [
                        SizedBox(height: 260, child: hero),
                        const SizedBox(height: AppSpacing.lg),
                        info,
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.detail});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final tint = AppColors.forType(
      detail.types.isEmpty ? '' : detail.types.first,
    ).withValues(alpha: 0.18);

    return DecoratedBox(
      decoration: BoxDecoration(color: tint, borderRadius: AppRadius.borderLg),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Semantics(
          image: true,
          label: formatName(detail.name),
          child: PokemonImage(url: detail.imageUrl, cacheWidth: 600),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.detail});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          formatNumber(detail.id),
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(formatName(detail.name), style: theme.textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [for (final type in detail.types) TypeChip(type: type)],
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: _Measure(
                label: l10n.detailHeight,
                value: l10n.heightValue(detail.heightMeters.toStringAsFixed(1)),
              ),
            ),
            Expanded(
              child: _Measure(
                label: l10n.detailWeight,
                value: l10n.weightValue(detail.weightKg.toStringAsFixed(1)),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.detailAbilities, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final ability in detail.abilities)
              Chip(label: Text(formatName(ability))),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.detailBaseStats, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        for (final stat in detail.stats) StatBar(stat: stat),
      ],
    );
  }
}

class _Measure extends StatelessWidget {
  const _Measure({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(value, style: theme.textTheme.titleLarge),
      ],
    );
  }
}
