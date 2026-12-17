import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_pane.dart';

/// Full-screen detail used on compact and medium widths. The header paints
/// behind the status bar and carries its own top bar with the back button.
class PokemonDetailPage extends StatelessWidget {
  const new({required this.pokemonId, super.key});

  final int pokemonId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PokemonDetailPane(
        pokemonId: pokemonId,
        onBack: () => context.go('/'),
      ),
    );
  }
}
