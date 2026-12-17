import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/di/injection.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_view.dart';

/// Detail content bound to its own cubit. Re-created when [pokemonId]
/// changes, so master-detail layouts reload on every selection.
class PokemonDetailPane extends StatelessWidget {
  const new({required this.pokemonId, this.onBack, super.key});

  final int pokemonId;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      key: ValueKey(pokemonId),
      providers: [
        BlocProvider(
          create: (_) {
            final cubit = getIt<PokemonDetailCubit>();
            unawaited(cubit.load(pokemonId));
            return cubit;
          },
        ),
        BlocProvider(
          create: (_) {
            final cubit = getIt<PokemonSpeciesCubit>();
            unawaited(cubit.load(pokemonId));
            return cubit;
          },
        ),
      ],
      child: PokemonDetailView(pokemonId: pokemonId, onBack: onBack),
    );
  }
}
