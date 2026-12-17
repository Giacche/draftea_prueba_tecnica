import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/theme/app_theme.dart';
import 'package:pokedex_app/core/ui/widgets/pokeball_watermark.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/favorite_button.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_image.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/species_section.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/stat_bar.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/type_chip.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Two layouts: a colored header above the data on narrow widths, and the
/// header as a side panel when there is room (landscape, tablet, desktop).
/// The whole screen is re-seeded with the primary type color.
class PokemonDetailContent extends StatelessWidget {
  const new({required this.detail, this.onBack, super.key});

  static const _sideBySideMinWidth = 600.0;
  static const _maxContentWidth = 1100.0;

  final PokemonDetail detail;

  /// Shows a top bar with a back button inside the header when set.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.forType(
      detail.types.isEmpty ? '' : detail.types.first,
    );
    final theme = AppTheme.seeded(color, Theme.of(context).brightness);

    return Theme(
      data: theme,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final sideBySide = constraints.maxWidth >= _sideBySideMinWidth;
          final statusInset = MediaQuery.paddingOf(context).top;
          final topInset = statusInset + AppSpacing.md;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxContentWidth),
              child: sideBySide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              AppSpacing.md,
                              topInset,
                              AppSpacing.sm,
                              AppSpacing.md,
                            ),
                            child: _Hero(
                              detail: detail,
                              color: color,
                              compact: false,
                              onBack: onBack,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 6,
                          child: SingleChildScrollView(
                            padding: EdgeInsets.fromLTRB(
                              AppSpacing.md,
                              topInset,
                              AppSpacing.lg,
                              AppSpacing.xl,
                            ),
                            child: _Body(detail: detail),
                          ),
                        ),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          _Hero(
                            detail: detail,
                            color: color,
                            compact: true,
                            topInset: statusInset,
                            onBack: onBack,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            child: _Body(detail: detail),
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const new({
    required this.detail,
    required this.color,
    required this.compact,
    required this.onBack,
    this.topInset = 0,
  });

  /// The side panel never squeezes the image below this height; it scrolls.
  static const _minImageHeight = 180.0;

  final PokemonDetail detail;
  final Color color;
  final bool compact;
  final double topInset;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final onColor = AppColors.onColor(color);

    final image = Semantics(
      image: true,
      label: formatName(detail.name),
      child: PokemonImage(
        url: detail.imageUrl,
        cacheWidth: 600,
        showPlaceholder: false,
      ),
    );

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          formatNumber(detail.id),
          style: textTheme.titleMedium?.copyWith(
            color: onColor.withValues(alpha: 0.7),
          ),
        ),
        Text(
          formatName(detail.name),
          style: textTheme.displaySmall?.copyWith(color: onColor),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final type in detail.types) TypeChip(type: type, onHero: true),
          ],
        ),
      ],
    );

    final topBar = Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
        0,
      ),
      child: Row(
        children: [
          if (onBack != null) BackButton(color: onColor, onPressed: onBack),
          const Spacer(),
          FavoriteButton(pokemon: detail.summary, color: onColor, size: 28),
        ],
      ),
    );

    final content = compact
        ? Column(
            children: [
              SizedBox(height: topInset),
              topBar,
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    Align(alignment: Alignment.centerLeft, child: header),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(height: 240, child: image),
                  ],
                ),
              ),
            ],
          )
        // On short landscape screens the header and the image do not fit:
        // the panel scrolls instead of overflowing.
        : CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    topBar,
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: header,
                    ),
                    Expanded(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: _minImageHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            0,
                            AppSpacing.lg,
                            AppSpacing.lg,
                          ),
                          child: Center(child: image),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, Color.lerp(color, Colors.black, 0.28)!],
        ),
        borderRadius: compact
            ? const BorderRadius.vertical(bottom: Radius.circular(40))
            : AppRadius.borderLg,
      ),
      child: Stack(
        children: [
          Positioned(
            right: -70,
            top: compact ? -10 : null,
            bottom: compact ? null : -60,
            child: PokeballWatermark(
              size: 280,
              color: Colors.white.withValues(alpha: 0.05),
            ),
          ),
          if (compact) content else Positioned.fill(child: content),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const new({required this.detail});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final total = detail.stats.fold<int>(0, (sum, stat) => sum + stat.value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SpeciesIntro(pokemonId: detail.id),
        Row(
          children: [
            Expanded(
              child: _Measure(
                icon: Icons.height_rounded,
                label: l10n.detailHeight,
                value: l10n.heightValue(detail.heightMeters.toStringAsFixed(1)),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _Measure(
                icon: Icons.fitness_center_rounded,
                label: l10n.detailWeight,
                value: l10n.weightValue(detail.weightKg.toStringAsFixed(1)),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        _SectionTitle(l10n.detailAbilities),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final ability in detail.abilities)
              Chip(
                avatar: Icon(
                  Icons.bolt_rounded,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                label: Text(formatName(ability)),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        _SectionTitle(l10n.detailBaseStats),
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: AppRadius.borderLg,
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                for (final stat in detail.stats) StatBar(stat: stat),
                const Divider(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.detailTotal,
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    Text('$total', style: theme.textTheme.titleLarge),
                  ],
                ),
              ],
            ),
          ),
        ),
        EvolutionSection(currentId: detail.id),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

class _Measure extends StatelessWidget {
  const new({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: AppRadius.borderLg,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(icon, color: scheme.onPrimaryContainer),
            const SizedBox(width: AppSpacing.sm + 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onPrimaryContainer.withValues(alpha: 0.7),
                    ),
                  ),
                  Text(
                    value,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
