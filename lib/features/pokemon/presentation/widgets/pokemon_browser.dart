import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/widgets/empty_view.dart';
import 'package:pokedex_app/core/ui/widgets/error_view.dart';
import 'package:pokedex_app/core/ui/widgets/offline_banner.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_grid_skeleton.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_results_grid.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/search_header.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Search header on top of either the paginated list or, while any filter is
/// active, the local results.
class PokemonBrowser extends StatelessWidget {
  const new({required this.onSelect, this.selectedId, super.key});

  final ValueChanged<int> onSelect;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SearchHeader(),
        Expanded(
          child: BlocBuilder<PokemonSearchCubit, PokemonSearchState>(
            builder: (context, state) {
              if (!state.isActive) {
                return PokemonListView(
                  onSelect: onSelect,
                  selectedId: selectedId,
                );
              }
              return _Results(
                state: state,
                onSelect: onSelect,
                selectedId: selectedId,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Results extends StatelessWidget {
  const new({
    required this.state,
    required this.onSelect,
    required this.selectedId,
  });

  final PokemonSearchState state;
  final ValueChanged<int> onSelect;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PokemonSearchCubit>();
    final l10n = context.l10n;

    switch (state.status) {
      case PokemonSearchStatus.idle:
      case PokemonSearchStatus.loading:
        return const PokemonGridSkeleton();
      case PokemonSearchStatus.failure:
        return ErrorView(failure: state.failure!, onRetry: cubit.retry);
      case PokemonSearchStatus.ready:
        if (state.results.isEmpty) {
          final onlyFavorites =
              state.favoritesOnly &&
              state.query.trim().isEmpty &&
              state.type == null;
          return EmptyView(
            icon: onlyFavorites
                ? Icons.favorite_border_rounded
                : Icons.search_off_rounded,
            title: onlyFavorites
                ? l10n.favoritesEmptyTitle
                : l10n.searchEmptyTitle,
            message: onlyFavorites
                ? l10n.favoritesEmptyMessage
                : l10n.searchEmptyMessage,
          );
        }
        return Column(
          children: [
            if (state.isFromCache) const OfflineBanner(),
            Expanded(
              child: PokemonResultsGrid(
                items: state.results,
                onSelect: onSelect,
                selectedId: selectedId,
              ),
            ),
          ],
        );
    }
  }
}
