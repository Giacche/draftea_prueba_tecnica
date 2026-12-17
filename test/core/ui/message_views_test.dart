import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/ui/widgets/empty_view.dart';
import 'package:pokedex_app/core/ui/widgets/error_view.dart';

import '../../helpers/fakes.dart';
import '../../helpers/pump_app.dart';

void main() {
  // A landscape phone leaves little more than this under the search header.
  const shortHeight = 120.0;

  Future<void> pumpShort(WidgetTester tester, Widget view) async {
    setScreenSize(tester, const Size(700, shortHeight));
    await pumpApp(tester, Scaffold(body: view), list: FakePokemonListCubit());
  }

  testWidgets('the empty view scrolls instead of overflowing', (tester) async {
    await pumpShort(
      tester,
      const EmptyView(
        icon: Icons.favorite_border_rounded,
        title: 'No favorites yet',
        message: 'Tap the heart on any Pokémon to save it here.',
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('No favorites yet'), findsOneWidget);
  });

  testWidgets('the error view scrolls instead of overflowing', (tester) async {
    await pumpShort(
      tester,
      ErrorView(failure: const NetworkFailure(), onRetry: () {}),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Retry'), findsOneWidget);
  });
}
