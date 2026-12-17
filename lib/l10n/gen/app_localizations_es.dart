// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Pokédex';

  @override
  String get retry => 'Reintentar';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get emptyTitle => 'Aún no hay Pokémon';

  @override
  String get emptyMessage => 'Conectate a internet para cargar la Pokédex.';

  @override
  String get offlineBanner => 'Sin conexión · mostrando datos guardados';

  @override
  String get errorNetwork =>
      'Sin conexión. Revisá tu internet e intentá de nuevo.';

  @override
  String errorServer(String code) {
    return 'El servidor tuvo un problema ($code). Intentá más tarde.';
  }

  @override
  String get errorNotFound => 'No encontramos ese Pokémon.';

  @override
  String get errorCache => 'No se pudieron leer los datos guardados.';

  @override
  String get errorUnknown => 'Algo salió mal.';

  @override
  String get loadMoreError => 'No se pudieron cargar más Pokémon.';

  @override
  String get detailHeight => 'Altura';

  @override
  String get detailWeight => 'Peso';

  @override
  String get detailTypes => 'Tipos';

  @override
  String get detailAbilities => 'Habilidades';

  @override
  String get detailBaseStats => 'Stats base';

  @override
  String get detailTotal => 'Total';

  @override
  String get detailPhysical => 'Físico';

  @override
  String get selectPokemon => 'Elegí un Pokémon';

  @override
  String heightValue(String value) {
    return '$value m';
  }

  @override
  String weightValue(String value) {
    return '$value kg';
  }
}
