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
  String get refreshError => 'Could not refresh the list.';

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

  @override
  String get searchHint => 'Search loaded Pokémon';

  @override
  String get clearSearch => 'Clear';

  @override
  String get filterFavorites => 'Favorites';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get searchEmptyTitle => 'No Pokémon found';

  @override
  String get searchEmptyMessage =>
      'Try another name, number or filter. Search covers the Pokémon you have already loaded: scroll the list to load more.';

  @override
  String get favoritesEmptyTitle => 'No favorites yet';

  @override
  String get favoritesEmptyMessage =>
      'Tap the heart on any Pokémon to save it here.';

  @override
  String get detailEvolutions => 'Evolution';

  @override
  String get noEvolutions => 'This Pokémon does not evolve.';

  @override
  String get legendary => 'Legendary';

  @override
  String get mythical => 'Mythical';

  @override
  String get habitat => 'Habitat';

  @override
  String levelShort(int level) {
    return 'Lv. $level';
  }

  @override
  String get speciesError => 'Could not load the Pokédex entry.';

  @override
  String get themeTooltip => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';
}
