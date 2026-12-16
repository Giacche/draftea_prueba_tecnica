import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/breakpoints.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_card.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Columns adapt to the width available, so landscape and wide windows
/// get more columns without extra breakpoints.
const pokemonGridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 180,
  mainAxisSpacing: AppSpacing.md,
  crossAxisSpacing: AppSpacing.md,
  childAspectRatio: 0.85,
);

class PokemonGrid extends StatefulWidget {
  const PokemonGrid({
    required this.items,
    required this.hasMore,
    required this.isLoadingMore,
    required this.loadMoreFailed,
    required this.onLoadMore,
    required this.onRefresh,
    required this.onSelect,
    this.selectedId,
    super.key,
  });

  final List<PokemonSummary> items;
  final bool hasMore;
  final bool isLoadingMore;
  final bool loadMoreFailed;
  final VoidCallback onLoadMore;
  final Future<void> Function() onRefresh;
  final ValueChanged<int> onSelect;
  final int? selectedId;

  @override
  State<PokemonGrid> createState() => _PokemonGridState();
}

class _PokemonGridState extends State<PokemonGrid> {
  static const _prefetchExtent = 600.0;

  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_maybeLoadMore);
    _scheduleCheck();
  }

  @override
  void didUpdateWidget(PokemonGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scheduleCheck();
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_maybeLoadMore)
      ..dispose();
    super.dispose();
  }

  /// Covers screens tall enough that the first page does not scroll at all.
  void _scheduleCheck() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeLoadMore());
  }

  void _maybeLoadMore() {
    if (!mounted || !_controller.hasClients) return;
    final canLoad =
        widget.hasMore && !widget.isLoadingMore && !widget.loadMoreFailed;
    if (canLoad && _controller.position.extentAfter < _prefetchExtent) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final showButton =
        Breakpoints.of(MediaQuery.sizeOf(context).width) != ScreenSize.compact;

    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: CustomScrollView(
        key: const PageStorageKey<String>('pokemon-grid'),
        controller: _controller,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.md),
            sliver: SliverGrid.builder(
              gridDelegate: pokemonGridDelegate,
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final pokemon = widget.items[index];
                return PokemonCard(
                  key: ValueKey(pokemon.id),
                  pokemon: pokemon,
                  isSelected: pokemon.id == widget.selectedId,
                  onTap: () => widget.onSelect(pokemon.id),
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: _Footer(
              isLoading: widget.isLoadingMore,
              failed: widget.loadMoreFailed,
              showLoadMoreButton: showButton && widget.hasMore,
              onLoadMore: widget.onLoadMore,
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.isLoading,
    required this.failed,
    required this.showLoadMoreButton,
    required this.onLoadMore,
  });

  final bool isLoading;
  final bool failed;
  final bool showLoadMoreButton;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final Widget child;
    if (isLoading) {
      child = const CircularProgressIndicator();
    } else if (failed) {
      child = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.loadMoreError),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(onPressed: onLoadMore, child: Text(l10n.retry)),
        ],
      );
    } else if (showLoadMoreButton) {
      child = OutlinedButton(onPressed: onLoadMore, child: Text(l10n.loadMore));
    } else {
      return const SizedBox(height: AppSpacing.lg);
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Center(child: child),
    );
  }
}
