import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// Search field plus favorites and type filters. Holds only the text
/// controller; every filter lives in [PokemonSearchCubit].
class SearchHeader extends StatefulWidget {
  const new({super.key});

  @override
  State<SearchHeader> createState() => _SearchHeaderState();
}

class _SearchHeaderState extends State<SearchHeader> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // The cubit outlives this widget, so the text survives navigation.
    _controller = TextEditingController(
      text: context.read<PokemonSearchCubit>().state.query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PokemonSearchCubit>();
    final l10n = context.l10n;

    return BlocConsumer<PokemonSearchCubit, PokemonSearchState>(
      // Filters cleared elsewhere must also empty the field.
      listenWhen: (previous, current) =>
          current.query != _controller.text && current.query.isEmpty,
      listener: (context, state) => _controller.clear(),
      builder: (context, state) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: SearchBar(
                controller: _controller,
                hintText: l10n.searchHint,
                // The default caps the width at 800, leaving it short on wide
                // screens such as a landscape phone.
                constraints: const BoxConstraints(minHeight: 56),
                elevation: const WidgetStatePropertyAll(0),
                leading: const Icon(Icons.search_rounded),
                trailing: [
                  if (state.query.isNotEmpty)
                    IconButton(
                      tooltip: l10n.clearSearch,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _controller.clear();
                        unawaited(cubit.setQuery(''));
                      },
                    ),
                ],
                onChanged: cubit.setQuery,
                textInputAction: TextInputAction.search,
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                children: [
                  _FilterPill(
                    label: l10n.filterFavorites,
                    icon: Icons.favorite_rounded,
                    color: Theme.of(context).colorScheme.primary,
                    selected: state.favoritesOnly,
                    onSelected: cubit.toggleFavoritesOnly,
                  ),
                  for (final type in AppColors.types)
                    _FilterPill(
                      label: typeLabel(l10n, type),
                      color: AppColors.forType(type),
                      selected: state.type == type,
                      onSelected: () => cubit.selectType(type),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FilterPill extends StatelessWidget {
  const new({
    required this.label,
    required this.color,
    required this.selected,
    required this.onSelected,
    this.icon,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onSelected;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onColor = AppColors.onColor(color);

    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: FilterChip(
        selected: selected,
        showCheckmark: false,
        avatar: icon == null
            ? CircleAvatar(backgroundColor: color, radius: 6)
            : Icon(icon, size: 18, color: selected ? onColor : color),
        label: Text(label),
        labelStyle: theme.textTheme.labelLarge?.copyWith(
          color: selected ? onColor : null,
        ),
        selectedColor: color,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}
