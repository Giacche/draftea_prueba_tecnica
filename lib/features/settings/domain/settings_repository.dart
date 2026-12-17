import 'package:pokedex_app/features/settings/domain/app_theme_mode.dart';

abstract interface class SettingsRepository {
  /// [AppThemeMode.system] when nothing was saved or it cannot be read.
  Future<AppThemeMode> getThemeMode();

  Future<void> setThemeMode(AppThemeMode mode);
}
