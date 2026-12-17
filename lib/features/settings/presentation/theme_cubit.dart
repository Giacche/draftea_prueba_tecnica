import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/features/settings/domain/app_theme_mode.dart';
import 'package:pokedex_app/features/settings/domain/settings_repository.dart';

@lazySingleton
class ThemeCubit extends Cubit<AppThemeMode> {
  new(this._repository) : super(AppThemeMode.system);

  final SettingsRepository _repository;

  Future<void> load() async {
    final mode = await _repository.getThemeMode();
    if (!isClosed) emit(mode);
  }

  /// Applies the change right away and persists it in the background.
  Future<void> select(AppThemeMode mode) async {
    emit(mode);
    await _repository.setThemeMode(mode);
  }
}
