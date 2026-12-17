// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pokédex';

  @override
  String get retry => 'Retry';

  @override
  String get loadMore => 'Load more';

  @override
  String get emptyTitle => 'No Pokémon yet';

  @override
  String get emptyMessage => 'Connect to the internet to load the Pokédex.';

  @override
  String get offlineBanner => 'Offline · showing saved data';

  @override
  String get errorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String errorServer(String code) {
    return 'The server had a problem ($code). Try again later.';
  }

  @override
  String get errorNotFound => 'We could not find that Pokémon.';

  @override
  String get errorCache => 'Saved data could not be read.';

  @override
  String get errorUnknown => 'Something went wrong.';

  @override
  String get loadMoreError => 'Could not load more Pokémon.';

  @override
  String get detailHeight => 'Height';

  @override
  String get detailWeight => 'Weight';

  @override
  String get detailTypes => 'Types';

  @override
  String get detailAbilities => 'Abilities';

  @override
  String get detailBaseStats => 'Base stats';

  @override
  String get detailTotal => 'Total';

  @override
  String get detailPhysical => 'Physical';

  @override
  String get selectPokemon => 'Select a Pokémon';

  @override
  String heightValue(String value) {
    return '$value m';
  }

  @override
  String weightValue(String value) {
    return '$value kg';
  }
}
