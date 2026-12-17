import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/breakpoints.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/pokeball_watermark.dart';
import 'package:pokedex_app/features/pokemon/presentation/navigation.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_page.dart';
import 'package:pokedex_app/features/pokemon/presentation/pages/pokemon_detail_pane.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_browser.dart';
import 'package:pokedex_app/features/settings/presentation/theme_menu.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Single page behind `/` and `/pokemon/:id`.
///
/// - expanded: master-detail, the list stays on screen next to the detail.
/// - compact/medium: the list, or the full-screen detail when [selectedId]
///   is set. The list scroll offset survives through `PageStorageKey`.
class PokedexPage extends StatelessWidget {
  const new({this.selectedId, super.key});

  final int? selectedId;

  static void open(BuildContext context, int id) => openPokemon(context, id);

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
          appBar: AppBar(
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.catching_pokemon_rounded,
                  color: Theme.of(context).colorScheme.primary,
                  size: 32,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  context.l10n.appTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
            actions: const [
              ThemeMenu(),
              SizedBox(width: AppSpacing.sm),
            ],
          ),
          body: SafeArea(
            child: isExpanded
                ? _MasterDetail(selectedId: selectedId)
                : PokemonBrowser(onSelect: (id) => open(context, id)),
          ),
        );
      },
    );
  }
}

class _MasterDetail extends StatelessWidget {
  const new({required this.selectedId});

  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final id = selectedId;
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: PokemonBrowser(
            selectedId: id,
            onSelect: (id) => PokedexPage.open(context, id),
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          flex: 6,
          child: id == null
              ? const _EmptyDetail()
              : PokemonDetailPane(pokemonId: id),
        ),
      ],
    );
  }
}

class _EmptyDetail extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PokeballWatermark(size: 160, color: theme.colorScheme.outlineVariant),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.l10n.selectPokemon,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
