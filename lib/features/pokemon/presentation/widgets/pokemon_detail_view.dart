import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/widgets/error_view.dart';
import 'package:pokedex_app/core/ui/widgets/offline_banner.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_skeleton.dart';

class PokemonDetailView extends StatelessWidget {
  const new({required this.pokemonId, this.hasBackButton = false, super.key});

  final int pokemonId;
  final bool hasBackButton;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PokemonDetailCubit>();

    return BlocBuilder<PokemonDetailCubit, PokemonDetailState>(
      builder: (context, state) {
        return switch (state) {
          PokemonDetailLoading() => PokemonDetailSkeleton(
            hasBackButton: hasBackButton,
          ),
          PokemonDetailFailure(:final failure) => ErrorView(
            failure: failure,
            onRetry: () => cubit.load(pokemonId),
          ),
          PokemonDetailSuccess(:final detail, :final isFromCache) => Column(
            children: [
              if (isFromCache)
                OfflineBanner(onRetry: () => cubit.load(pokemonId)),
              Expanded(
                child: PokemonDetailContent(
                  detail: detail,
                  hasBackButton: hasBackButton,
                ),
              ),
            ],
          ),
        };
      },
    );
  }
}
