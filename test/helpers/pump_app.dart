import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/di/injection.dart';
import 'package:pokedex_app/core/ui/theme/app_theme.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';

import 'fakes.dart';

/// Sets the logical size of the test window (device pixel ratio 1).
void setScreenSize(WidgetTester tester, Size size) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
}

/// Registers fake cubits in [getIt] so pages resolve them like in the app.
Future<void> registerFakeCubits({
  required FakePokemonListCubit list,
  PokemonDetailState detail = const PokemonDetailState.loading(),
  void Function(FakePokemonDetailCubit cubit)? onDetailCreated,
}) async {
  await getIt.reset();
  getIt
    ..registerSingleton<PokemonListCubit>(list)
    ..registerFactory<PokemonDetailCubit>(() {
      final cubit = FakePokemonDetailCubit(detail);
      onDetailCreated?.call(cubit);
      return cubit;
    });
  addTearDown(getIt.reset);
}

/// Pumps [child] inside a localized Material app with [list] provided.
Future<void> pumpApp(
  WidgetTester tester,
  Widget child, {
  required FakePokemonListCubit list,
  Locale locale = const Locale('en'),
  ThemeData? theme,
}) async {
  await tester.pumpWidget(
    BlocProvider<PokemonListCubit>.value(
      value: list,
      child: MaterialApp(
        theme: theme ?? AppTheme.light,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    ),
  );
  await tester.pump();
}

extension SettleX on WidgetTester {
  /// `pumpAndSettle` never ends while skeletons pulse, so advance fixed frames.
  Future<void> settle() async {
    for (var i = 0; i < 4; i++) {
      await pump(const Duration(milliseconds: 250));
    }
  }
}
