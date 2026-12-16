import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/app_scroll_behavior.dart';
import 'package:pokedex_app/app/router.dart';
import 'package:pokedex_app/core/di/injection.dart';
import 'package:pokedex_app/core/ui/theme/app_theme.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';

class PokedexApp extends StatefulWidget {
  const PokedexApp({this.initialLocation = '/', super.key});

  final String initialLocation;

  @override
  State<PokedexApp> createState() => _PokedexAppState();
}

class _PokedexAppState extends State<PokedexApp> {
  late final GoRouter _router = createRouter(
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The list cubit lives above the router so pagination state survives
    // navigation between the list and the detail.
    return BlocProvider(
      create: (_) {
        final cubit = getIt<PokemonListCubit>();
        unawaited(cubit.load());
        return cubit;
      },
      child: MaterialApp.router(
        onGenerateTitle: (context) => context.l10n.appTitle,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        scrollBehavior: const AppScrollBehavior(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: _router,
      ),
    );
  }
}
