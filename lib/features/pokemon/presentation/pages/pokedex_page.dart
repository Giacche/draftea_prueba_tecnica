import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/core/ui/breakpoints.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_page.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_pane.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Single page behind `/` and `/pokemon/:id`.
///
/// - expanded: master-detail, the list stays on screen next to the detail.
/// - compact/medium: the list, or the full-screen detail when [selectedId]
///   is set. The list scroll offset survives through `PageStorageKey`.
class PokedexPage extends StatelessWidget {
  const PokedexPage({this.selectedId, super.key});

  final int? selectedId;

  static void open(BuildContext context, int id) => context.go('/pokemon/$id');

  @override
  Widget build(BuildContext context) {
    // The detail is a state of this page, not a pushed route: the system
    // back button must return to `/` instead of leaving the app.
    return PopScope(
      canPop: selectedId == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go('/');
      },
      child: _buildLayout(),
    );
  }

  Widget _buildLayout() {
    return ResponsiveBuilder(
      builder: (context, size) {
        final isExpanded = size == ScreenSize.expanded;

        if (!isExpanded && selectedId != null) {
          return PokemonDetailPage(pokemonId: selectedId!);
        }

        return Scaffold(
          appBar: AppBar(title: Text(context.l10n.appTitle)),
          body: SafeArea(
            child: isExpanded
                ? _MasterDetail(selectedId: selectedId)
                : PokemonListView(
                    onSelect: (id) => open(context, id),
                  ),
          ),
        );
      },
    );
  }
}

class _MasterDetail extends StatelessWidget {
  const _MasterDetail({required this.selectedId});

  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final id = selectedId;
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: PokemonListView(
            selectedId: id,
            onSelect: (id) => PokedexPage.open(context, id),
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          flex: 6,
          child: id == null
              ? Center(child: Text(context.l10n.selectPokemon))
              : PokemonDetailPane(pokemonId: id),
        ),
      ],
    );
  }
}
