import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_pane.dart';

/// Full-screen detail used on compact and medium widths. The header paints
/// behind the status bar, so the back button floats above the content.
class PokemonDetailPage extends StatelessWidget {
  const new({required this.pokemonId, super.key});

  final int pokemonId;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: PokemonDetailPane(pokemonId: pokemonId, hasBackButton: true),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: BackButton(
                  style: IconButton.styleFrom(
                    backgroundColor: scheme.surface.withValues(alpha: 0.85),
                  ),
                  onPressed: () => context.go('/'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
