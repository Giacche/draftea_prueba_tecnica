import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/skeleton.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/features/pokemon/presentation/navigation.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_image.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Pokédex entry, category and rarity. Hidden when the species could not be
/// loaded, so the rest of the detail stays clean.
class SpeciesIntro extends StatelessWidget {
  const new({required this.pokemonId, super.key});

  final int pokemonId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PokemonSpeciesCubit, PokemonSpeciesState>(
      builder: (context, state) {
        return switch (state) {
          PokemonSpeciesLoading() => const _IntroSkeleton(),
          PokemonSpeciesFailure() => _IntroError(
            onRetry: () => context.read<PokemonSpeciesCubit>().load(pokemonId),
          ),
          PokemonSpeciesSuccess(:final species) => _IntroContent(
            species: species,
          ),
        };
      },
    );
  }
}

class _IntroContent extends StatelessWidget {
  const new({required this.species});

  final PokemonSpecies species;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final genus = species.genus(lang);
    final description = species.description(lang);
    final habitat = species.habitat;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (genus != null)
                Text(
                  genus,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              if (species.isLegendary)
                _Badge(label: l10n.legendary, icon: Icons.stars_rounded),
              if (species.isMythical)
                _Badge(label: l10n.mythical, icon: Icons.auto_awesome_rounded),
              if (habitat != null)
                _Badge(
                  label: '${l10n.habitat}: ${habitatLabel(l10n, habitat)}',
                  icon: Icons.landscape_rounded,
                ),
            ],
          ),
          if (description != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(description, style: theme.textTheme.bodyLarge),
          ],
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const new({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: const BorderRadius.all(Radius.circular(99)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm + 2,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: scheme.onSecondaryContainer),
            const SizedBox(width: AppSpacing.xs),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSecondaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(width: 140, height: 18),
          SizedBox(height: AppSpacing.sm),
          SkeletonBox(width: double.infinity, height: 14),
          SizedBox(height: AppSpacing.xs),
          SkeletonBox(width: double.infinity, height: 14),
        ],
      ),
    );
  }
}

class _IntroError extends StatelessWidget {
  const new({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Row(
        children: [
          Icon(Icons.cloud_off_rounded, color: theme.colorScheme.outline),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              context.l10n.speciesError,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(onPressed: onRetry, child: Text(context.l10n.retry)),
        ],
      ),
    );
  }
}

/// Evolution line. Branching lines (Eevee) stack their branches vertically.
class EvolutionSection extends StatelessWidget {
  const new({required this.currentId, super.key});

  final int currentId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PokemonSpeciesCubit, PokemonSpeciesState>(
      builder: (context, state) {
        if (state is! PokemonSpeciesSuccess) return const SizedBox.shrink();
        final chain = state.species.evolutionChain;
        if (chain == null) return const SizedBox.shrink();

        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
                child: Text(
                  context.l10n.detailEvolutions,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              if (!chain.hasEvolutions)
                Text(
                  context.l10n.noEvolutions,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: _Branch(node: chain, currentId: currentId),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Branch extends StatelessWidget {
  const new({required this.node, required this.currentId});

  /// Lines with more branches than this (Eevee) become a wrapped grid.
  static const _fanOutThreshold = 3;

  final EvolutionNode node;
  final int currentId;

  @override
  Widget build(BuildContext context) {
    final mon = _EvolutionMon(node: node, isCurrent: node.id == currentId);
    if (!node.hasEvolutions) return mon;

    if (node.children.length > _fanOutThreshold) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Column(
          children: [
            mon,
            const Icon(Icons.arrow_downward_rounded),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                for (final child in node.children)
                  Column(
                    children: [
                      _EvolutionMon(
                        node: child,
                        isCurrent: child.id == currentId,
                      ),
                      _TriggerLabel(node: child),
                    ],
                  ),
              ],
            ),
          ],
        ),
      );
    }

    return Row(
      children: [
        mon,
        Column(
          children: [
            for (final child in node.children)
              Row(
                children: [
                  _Arrow(node: child),
                  _Branch(node: child, currentId: currentId),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class _EvolutionMon extends StatelessWidget {
  const new({required this.node, required this.isCurrent});

  final EvolutionNode node;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: formatName(node.name),
      excludeSemantics: true,
      child: InkWell(
        borderRadius: AppRadius.borderLg,
        onTap: isCurrent ? null : () => openPokemon(context, node.id),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: Column(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                  border: isCurrent
                      ? Border.all(color: scheme.primary, width: 3)
                      : null,
                ),
                child: SizedBox(
                  width: 84,
                  height: 84,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: PokemonImage(url: node.imageUrl, cacheWidth: 200),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                formatName(node.name),
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: isCurrent ? FontWeight.w700 : null,
                ),
              ),
              Text(
                formatNumber(node.id),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String? _triggerText(BuildContext context, EvolutionNode node) {
  final level = node.minLevel;
  final item = node.item;
  if (level != null) return context.l10n.levelShort(level);
  return item == null ? null : formatName(item);
}

class _Arrow extends StatelessWidget {
  const new({required this.node});

  final EvolutionNode node;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.arrow_forward_rounded,
              color: Theme.of(context).colorScheme.outline,
            ),
            _TriggerLabel(node: node),
          ],
        ),
      ),
    );
  }
}

class _TriggerLabel extends StatelessWidget {
  const new({required this.node});

  final EvolutionNode node;

  @override
  Widget build(BuildContext context) {
    final label = _triggerText(context, node);
    if (label == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Text(
      label,
      textAlign: TextAlign.center,
      style: theme.textTheme.labelSmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
