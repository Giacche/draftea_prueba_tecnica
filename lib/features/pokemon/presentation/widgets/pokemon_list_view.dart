import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/widgets/empty_view.dart';
import 'package:pokedex_app/core/ui/widgets/error_banner.dart';
import 'package:pokedex_app/core/ui/widgets/error_view.dart';
import 'package:pokedex_app/core/ui/widgets/offline_banner.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_grid.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_grid_skeleton.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Renders every state of the list. Holds no logic: it only forwards
/// callbacks to [PokemonListCubit].
class PokemonListView extends StatelessWidget {
  const new({required this.onSelect, this.selectedId, super.key});

  final ValueChanged<int> onSelect;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PokemonListCubit>();

    return BlocBuilder<PokemonListCubit, PokemonListState>(
      builder: (context, state) {
        switch (state.status) {
          case PokemonListStatus.initial:
          case PokemonListStatus.loading:
            return const PokemonGridSkeleton();
          case PokemonListStatus.failure:
            return ErrorView(failure: state.failure!, onRetry: cubit.retry);
          case PokemonListStatus.success:
            if (state.items.isEmpty) {
              return EmptyView(
                icon: Icons.catching_pokemon_rounded,
                title: context.l10n.emptyTitle,
                message: context.l10n.emptyMessage,
              );
            }
            return Column(
              children: [
                if (state.refreshFailure != null)
                  ErrorBanner(
                    message: context.l10n.refreshError,
                    onRetry: cubit.refresh,
                  )
                else if (state.isFromCache)
                  OfflineBanner(onRetry: cubit.refresh),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: state.isRefreshing
                        ? const PokemonGridSkeleton(key: ValueKey('skeleton'))
                        : PokemonGrid(
                            key: const ValueKey('grid'),
                            items: state.items,
                            hasMore: state.hasMore,
                            isLoadingMore: state.isLoadingMore,
                            loadMoreFailed: state.loadMoreFailure != null,
                            onLoadMore: cubit.loadMore,
                            onRefresh: cubit.refresh,
                            onSelect: onSelect,
                            selectedId: selectedId,
                          ),
                  ),
                ),
              ],
            );
        }
      },
    );
  }
}
