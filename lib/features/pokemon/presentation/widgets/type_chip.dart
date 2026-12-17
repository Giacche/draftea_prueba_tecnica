import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/l10n/l10n.dart';

class TypeChip extends StatelessWidget {
  const new({required this.type, this.onHero = false, super.key});

  final String type;

  /// On a type-colored hero the chip turns translucent white to stay visible.
  final bool onHero;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.forType(type);
    final background = onHero ? Colors.white.withValues(alpha: 0.25) : color;
    final foreground = onHero ? Colors.white : AppColors.onColor(color);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: const BorderRadius.all(Radius.circular(99)),
        border: onHero
            ? Border.all(color: Colors.white.withValues(alpha: 0.5))
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 1,
        ),
        child: Text(
          typeLabel(context.l10n, type),
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: foreground),
        ),
      ),
    );
  }
}
