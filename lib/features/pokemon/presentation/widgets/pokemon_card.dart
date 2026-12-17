import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/image_palette.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/pokeball_watermark.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/favorite_button.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_image.dart';

/// Card tinted with the dominant colors of the artwork. Lifts on hover so it
/// feels interactive with a mouse, and fades in the first time it is built.
class PokemonCard extends StatefulWidget {
  const new({
    required this.pokemon,
    required this.onTap,
    this.isSelected = false,
    super.key,
  });

  final PokemonSummary pokemon;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  State<PokemonCard> createState() => _PokemonCardState();
}

class _PokemonCardState extends State<PokemonCard> {
  Future<ColorScheme?>? _scheme;
  Brightness? _brightness;
  bool _hovered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final brightness = Theme.of(context).brightness;
    if (brightness != _brightness) {
      _brightness = brightness;
      _scheme = ImagePalette.schemeFor(widget.pokemon.imageUrl, brightness);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = formatName(widget.pokemon.name);

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: '$name, ${formatNumber(widget.pokemon.id)}',
      excludeSemantics: true,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        builder: (context, t, child) => Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - t)),
            child: child,
          ),
        ),
        child: FutureBuilder<ColorScheme?>(
          future: _scheme,
          builder: (context, snapshot) {
            final tint = snapshot.data;
            final background =
                tint?.primaryContainer ??
                theme.colorScheme.surfaceContainerHighest;
            final foreground =
                tint?.onPrimaryContainer ?? theme.colorScheme.onSurface;

            return MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _hovered = true),
              onExit: (_) => setState(() => _hovered = false),
              child: AnimatedScale(
                scale: _hovered ? 1.03 : 1,
                duration: const Duration(milliseconds: 150),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: AppRadius.borderLg,
                    border: widget.isSelected
                        ? Border.all(color: theme.colorScheme.primary, width: 3)
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: background.withValues(
                          alpha: _hovered ? 0.6 : 0.3,
                        ),
                        blurRadius: _hovered ? 20 : 8,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: AppRadius.borderLg,
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        onTap: widget.onTap,
                        child: _CardBody(
                          pokemon: widget.pokemon,
                          name: name,
                          foreground: foreground,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CardBody extends StatelessWidget {
  const new({
    required this.pokemon,
    required this.name,
    required this.foreground,
  });

  final PokemonSummary pokemon;
  final String name;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        Positioned(
          right: -28,
          bottom: -28,
          child: PokeballWatermark(
            size: 120,
            color: foreground.withValues(alpha: 0.05),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  FavoriteButton(pokemon: pokemon, color: foreground, size: 20),
                  const Spacer(),
                  Text(
                    formatNumber(pokemon.id),
                    style: textTheme.labelLarge?.copyWith(
                      color: foreground.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
              // Full width keeps the image centered like its placeholder;
              // otherwise it shrinks to its aspect ratio and sticks left.
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: PokemonImage(
                    url: pokemon.imageUrl,
                    showPlaceholder: false,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
