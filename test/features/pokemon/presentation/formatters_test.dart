import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/features/pokemon/presentation/formatters.dart';
import 'package:pokedex_app/l10n/gen/app_localizations_en.dart';
import 'package:pokedex_app/l10n/gen/app_localizations_es.dart';

void main() {
  final en = AppLocalizationsEn();
  final es = AppLocalizationsEs();

  test('formats slugs and numbers', () {
    expect(formatName('special-attack'), 'Special Attack');
    expect(formatNumber(7), '#007');
  });

  test('translates types, stats and habitats', () {
    expect(typeLabel(es, 'fire'), 'Fuego');
    expect(typeLabel(en, 'fire'), 'Fire');
    expect(statLabel(es, 'special-defense'), 'Defensa especial');
    expect(statLabel(en, 'hp'), 'HP');
    expect(habitatLabel(es, 'waters-edge'), 'Orilla del agua');
  });

  test('falls back to the formatted slug for unknown names', () {
    expect(typeLabel(es, 'shadow'), 'Shadow');
    expect(statLabel(es, 'new-stat'), 'New Stat');
    expect(habitatLabel(es, 'deep-sea'), 'Deep Sea');
  });
}
