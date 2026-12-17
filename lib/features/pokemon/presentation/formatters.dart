import 'package:pokedex_app/l10n/gen/app_localizations.dart';

/// `special-attack` -> `Special Attack`.
String formatName(String raw) {
  return raw
      .split('-')
      .where((part) => part.isNotEmpty)
      .map((part) => part[0].toUpperCase() + part.substring(1))
      .join(' ');
}

/// `25` -> `#025`.
String formatNumber(int id) => '#${id.toString().padLeft(3, '0')}';

/// Localized label for a PokéAPI type, stat or habitat slug; unknown slugs
/// fall back to the formatted slug.

String typeLabel(AppLocalizations l10n, String slug) {
  return switch (slug) {
    'normal' => l10n.typeNormal,
    'fire' => l10n.typeFire,
    'water' => l10n.typeWater,
    'electric' => l10n.typeElectric,
    'grass' => l10n.typeGrass,
    'ice' => l10n.typeIce,
    'fighting' => l10n.typeFighting,
    'poison' => l10n.typePoison,
    'ground' => l10n.typeGround,
    'flying' => l10n.typeFlying,
    'psychic' => l10n.typePsychic,
    'bug' => l10n.typeBug,
    'rock' => l10n.typeRock,
    'ghost' => l10n.typeGhost,
    'dragon' => l10n.typeDragon,
    'dark' => l10n.typeDark,
    'steel' => l10n.typeSteel,
    'fairy' => l10n.typeFairy,
    _ => formatName(slug),
  };
}

String statLabel(AppLocalizations l10n, String slug) {
  return switch (slug) {
    'hp' => l10n.statHp,
    'attack' => l10n.statAttack,
    'defense' => l10n.statDefense,
    'special-attack' => l10n.statSpecialAttack,
    'special-defense' => l10n.statSpecialDefense,
    'speed' => l10n.statSpeed,
    _ => formatName(slug),
  };
}

String habitatLabel(AppLocalizations l10n, String slug) {
  return switch (slug) {
    'cave' => l10n.habitatCave,
    'forest' => l10n.habitatForest,
    'grassland' => l10n.habitatGrassland,
    'mountain' => l10n.habitatMountain,
    'rare' => l10n.habitatRare,
    'rough-terrain' => l10n.habitatRoughTerrain,
    'sea' => l10n.habitatSea,
    'urban' => l10n.habitatUrban,
    'waters-edge' => l10n.habitatWatersEdge,
    _ => formatName(slug),
  };
}
