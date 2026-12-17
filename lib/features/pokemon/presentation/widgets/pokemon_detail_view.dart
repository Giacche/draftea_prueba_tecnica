import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/error_view.dart';
import 'package:pokedex_app/core/ui/widgets/offline_banner.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_detail_skeleton.dart';

class PokemonDetailView extends StatelessWidget {
  const new({required this.pokemonId, this.onBack, super.key});

  final int pokemonId;

  /// Set when the detail is a full screen and needs its own back button.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PokemonDetailCubit>();

    return BlocBuilder<PokemonDetailCubit, PokemonDetailState>(
      builder: (context, state) {
        return switch (state) {
          PokemonDetailLoading() => _withTopBar(const PokemonDetailSkeleton()),
          PokemonDetailFailure(:final failure) => _withTopBar(
            ErrorView(failure: failure, onRetry: () => cubit.load(pokemonId)),
          ),
          PokemonDetailSuccess(:final detail, :final isFromCache) => Column(
            children: [
              if (isFromCache)
                _OfflineBar(
                  inset: onBack != null,
                  onRetry: () => cubit.load(pokemonId),
                ),
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: isFromCache,
                  child: PokemonDetailContent(detail: detail, onBack: onBack),
                ),
              ),
            ],
          ),
        };
      },
    );
  }

  /// Loading and error states have no colored header, so they get a plain bar.
  Widget _withTopBar(Widget child) {
    final back = onBack;
    if (back == null) return child;
    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: BackButton(onPressed: back),
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}

class _OfflineBar extends StatelessWidget {
  const new({required this.inset, required this.onRetry});

  final bool inset;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final banner = OfflineBanner(onRetry: onRetry);
    return inset ? SafeArea(bottom: false, child: banner) : banner;
  }
}
