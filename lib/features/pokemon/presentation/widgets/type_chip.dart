import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';

class TypeChip extends StatelessWidget {
  const TypeChip({required this.type, super.key});

  final String type;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.forType(type);
    final onColor =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : Colors.black87;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.borderLg,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        child: Text(
          formatName(type),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: onColor,
          ),
        ),
      ),
    );
  }
}
