import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/l10n/l10n.dart';

class StatBar extends StatelessWidget {
  const new({required this.stat, super.key});

  /// Reference value for a full bar. Few base stats go above it.
  static const maxValue = 200;

  final PokemonStat stat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = statLabel(context.l10n, stat.name);
    final color = AppColors.forStat(stat.value);

    return Semantics(
      label: '$label ${stat.value}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs + 2),
        child: Row(
          children: [
            SizedBox(
              width: 132,
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            SizedBox(
              width: 36,
              child: Text(
                '${stat.value}',
                textAlign: TextAlign.end,
                style: theme.textTheme.titleSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _AnimatedBar(
                fraction: (stat.value / maxValue).clamp(0, 1),
                color: color,
                track: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  const new({required this.fraction, required this.color, required this.track});

  final double fraction;
  final Color color;
  final Color track;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: fraction),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(99)),
        child: LinearProgressIndicator(
          value: value,
          minHeight: 10,
          color: color,
          backgroundColor: track,
        ),
      ),
    );
  }
}
