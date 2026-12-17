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
  String get refreshError => 'No se pudo actualizar el listado.';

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

  @override
  String get searchHint => 'Buscar entre los Pokémon cargados';

  @override
  String get clearSearch => 'Limpiar';

  @override
  String get filterFavorites => 'Favoritos';

  @override
  String get addFavorite => 'Agregar a favoritos';

  @override
  String get removeFavorite => 'Quitar de favoritos';

  @override
  String get searchEmptyTitle => 'No encontramos Pokémon';

  @override
  String get searchEmptyMessage =>
      'Probá con otro nombre, número o filtro. La búsqueda abarca los Pokémon que ya cargaste: scrolleá el listado para cargar más.';

  @override
  String get favoritesEmptyTitle => 'Todavía no tenés favoritos';

  @override
  String get favoritesEmptyMessage =>
      'Tocá el corazón de cualquier Pokémon para guardarlo acá.';

  @override
  String get detailEvolutions => 'Evolución';

  @override
  String get noEvolutions => 'Este Pokémon no evoluciona.';

  @override
  String get legendary => 'Legendario';

  @override
  String get mythical => 'Mítico';

  @override
  String get habitat => 'Hábitat';

  @override
  String levelShort(int level) {
    return 'Nv. $level';
  }

  @override
  String get speciesError => 'No se pudo cargar la entrada de la Pokédex.';

  @override
  String get themeTooltip => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get typeNormal => 'Normal';

  @override
  String get typeFire => 'Fuego';

  @override
  String get typeWater => 'Agua';

  @override
  String get typeElectric => 'Eléctrico';

  @override
  String get typeGrass => 'Planta';

  @override
  String get typeIce => 'Hielo';

  @override
  String get typeFighting => 'Lucha';

  @override
  String get typePoison => 'Veneno';

  @override
  String get typeGround => 'Tierra';

  @override
  String get typeFlying => 'Volador';

  @override
  String get typePsychic => 'Psíquico';

  @override
  String get typeBug => 'Bicho';

  @override
  String get typeRock => 'Roca';

  @override
  String get typeGhost => 'Fantasma';

  @override
  String get typeDragon => 'Dragón';

  @override
  String get typeDark => 'Siniestro';

  @override
  String get typeSteel => 'Acero';

  @override
  String get typeFairy => 'Hada';

  @override
  String get statHp => 'PS';

  @override
  String get statAttack => 'Ataque';

  @override
  String get statDefense => 'Defensa';

  @override
  String get statSpecialAttack => 'Ataque especial';

  @override
  String get statSpecialDefense => 'Defensa especial';

  @override
  String get statSpeed => 'Velocidad';

  @override
  String get habitatCave => 'Cueva';

  @override
  String get habitatForest => 'Bosque';

  @override
  String get habitatGrassland => 'Pradera';

  @override
  String get habitatMountain => 'Montaña';

  @override
  String get habitatRare => 'Raro';

  @override
  String get habitatRoughTerrain => 'Terreno accidentado';

  @override
  String get habitatSea => 'Mar';

  @override
  String get habitatUrban => 'Urbano';

  @override
  String get habitatWatersEdge => 'Orilla del agua';
}
