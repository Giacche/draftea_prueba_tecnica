import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';

class StatBar extends StatelessWidget {
  const new({required this.stat, super.key});

  /// Reference value for a full bar. Few base stats go above it.
  static const maxValue = 200;

  final PokemonStat stat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = formatName(stat.name);

    return Semantics(
      label: '$label ${stat.value}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            SizedBox(
              width: 128,
              child: Text(label, style: theme.textTheme.bodyMedium),
            ),
            SizedBox(
              width: 40,
              child: Text(
                '${stat.value}',
                textAlign: TextAlign.end,
                style: theme.textTheme.titleSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: ClipRRect(
                borderRadius: AppRadius.borderSm,
                child: LinearProgressIndicator(
                  value: (stat.value / maxValue).clamp(0, 1),
                  minHeight: 8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
