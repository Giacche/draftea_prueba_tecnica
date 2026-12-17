import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/settings/data/settings_local_data_source.dart';
import 'package:pokedex_app/features/settings/data/settings_repository_impl.dart';
import 'package:pokedex_app/features/settings/domain/app_theme_mode.dart';
import 'package:pokedex_app/features/settings/domain/settings_repository.dart';
import 'package:pokedex_app/features/settings/presentation/theme_cubit.dart';
import 'package:pokedex_app/features/settings/presentation/theme_menu.dart';

import '../../helpers/fakes.dart';
import '../../helpers/pump_app.dart';

class _MockLocal extends Mock implements SettingsLocalDataSource;

class _MockReporter extends Mock implements ErrorReporter;

class _MockRepository extends Mock implements SettingsRepository;

void main() {
  group('SettingsLocalDataSource', () {
    late AppDatabase db;
    late SettingsLocalDataSourceImpl local;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      local = SettingsLocalDataSourceImpl(db);
    });

    tearDown(() => db.close());

    test('reads null until something is written, then overwrites', () async {
      expect(await local.read('k'), isNull);

      await local.write('k', 'a');
      await local.write('k', 'b');

      expect(await local.read('k'), 'b');
    });
  });

  group('SettingsRepositoryImpl', () {
    late _MockLocal local;
    late _MockReporter reporter;
    late SettingsRepositoryImpl repository;

    setUp(() {
      local = _MockLocal();
      reporter = _MockReporter();
      repository = SettingsRepositoryImpl(local, reporter);
    });

    test('defaults to the system theme when nothing is saved', () async {
      when(() => local.read('theme_mode')).thenAnswer((_) async => null);

      expect(await repository.getThemeMode(), AppThemeMode.system);
    });

    test('ignores an unknown stored value', () async {
      when(() => local.read('theme_mode')).thenAnswer((_) async => 'sepia');

      expect(await repository.getThemeMode(), AppThemeMode.system);
    });

    test('reads and writes the mode by name', () async {
      when(() => local.read('theme_mode')).thenAnswer((_) async => 'dark');
      when(() => local.write(any(), any())).thenAnswer((_) async {});

      expect(await repository.getThemeMode(), AppThemeMode.dark);
      await repository.setThemeMode(AppThemeMode.light);

      verify(() => local.write('theme_mode', 'light')).called(1);
    });

    test('falls back to system and reports when storage fails', () async {
      when(() => local.read(any())).thenThrow(const CacheException());
      when(() => local.write(any(), any())).thenThrow(const CacheException());

      expect(await repository.getThemeMode(), AppThemeMode.system);
      await repository.setThemeMode(AppThemeMode.dark);

      verify(() => reporter.report(any(), any(), any())).called(2);
    });
  });

  group('ThemeCubit', () {
    late _MockRepository repository;
    late ThemeCubit cubit;

    setUpAll(() => registerFallbackValue(AppThemeMode.system));

    setUp(() {
      repository = _MockRepository();
      when(() => repository.setThemeMode(any())).thenAnswer((_) async {});
      cubit = ThemeCubit(repository);
    });

    tearDown(() => cubit.close());

    test('starts on system and loads the saved mode', () async {
      expect(cubit.state, AppThemeMode.system);
      when(() => repository.getThemeMode())
          .thenAnswer((_) async => AppThemeMode.dark);

      await cubit.load();

      expect(cubit.state, AppThemeMode.dark);
    });

    test('select applies the mode and persists it', () async {
      await cubit.select(AppThemeMode.light);

      expect(cubit.state, AppThemeMode.light);
      verify(() => repository.setThemeMode(AppThemeMode.light)).called(1);
    });
  });

  group('ThemeMenu', () {
    testWidgets('lists the three modes and selects one', (tester) async {
      final theme = FakeThemeCubit();
      await pumpApp(
        tester,
        const Scaffold(body: ThemeMenu()),
        list: FakePokemonListCubit(),
        themeCubit: theme,
      );

      await tester.tap(find.byTooltip('Theme'));
      await tester.pumpAndSettle();

      expect(find.text('System'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      expect(theme.selected, [AppThemeMode.dark]);
    });
  });
}
