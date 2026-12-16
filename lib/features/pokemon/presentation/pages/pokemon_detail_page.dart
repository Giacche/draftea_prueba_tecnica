import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_pane.dart';

/// Full-screen detail used on compact and medium widths.
class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({required this.pokemonId, super.key});

  final int pokemonId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/')),
      ),
      body: SafeArea(child: PokemonDetailPane(pokemonId: pokemonId)),
    );
  }
}
