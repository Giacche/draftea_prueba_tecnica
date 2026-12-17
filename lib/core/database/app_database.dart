import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('PokemonSummaryRow')
class PokemonSummaries extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text()();

  /// Global order in the Pokédex (offset + index), used to rebuild pages.
  IntColumn get position => integer()();
  DateTimeColumn get cachedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PokemonDetailRow')
class PokemonDetails extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text()();
  IntColumn get height => integer()();
  IntColumn get weight => integer()();
  TextColumn get typesJson => text()();
  TextColumn get statsJson => text()();
  TextColumn get abilitiesJson => text()();
  DateTimeColumn get cachedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CacheMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Generic JSON cache for resources that are read whole (species, evolution
/// chains, type members, the catalog).
@DataClassName('JsonCacheRow')
class JsonCache extends Table {
  TextColumn get key => text()();
  TextColumn get json => text()();
  DateTimeColumn get cachedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Small user preferences (theme, ...), stored as text.
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// User data, unlike the caches: it must survive every migration.
@DataClassName('FavoriteRow')
class Favorites extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    PokemonSummaries,
    PokemonDetails,
    CacheMeta,
    JsonCache,
    Favorites,
    Settings,
  ],
)
class AppDatabase extends _$AppDatabase {
  new() : super(_openConnection());

  // The generated base class names its parameter `e`, hence no super param.
  // ignore: use_super_parameters
  new forTesting(QueryExecutor executor) : super(executor);

  /// Bump together with a [MigrationStrategy] step when a table changes.
  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Only additive steps: favorites are user data and cannot be rebuilt.
      if (from < 2) {
        await m.createTable(jsonCache);
        await m.createTable(favorites);
      }
      if (from < 3) await m.createTable(settings);
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'pokedex',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
