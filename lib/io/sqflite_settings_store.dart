import 'package:octimemo/io/settings_store.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// [SettingsStore] backed by a key/value table in its own database file,
/// so the notes database and its version stay untouched.
final class SqfliteSettingsStore implements SettingsStore {
  SqfliteSettingsStore._(this._db);

  /// Opens (creating on first run) the settings database.
  ///
  /// [factory] and [path] exist for tests: pass `databaseFactoryFfi` and
  /// `inMemoryDatabasePath` to run without a device.
  static Future<SqfliteSettingsStore> open({
    DatabaseFactory? factory,
    String? path,
  }) async {
    final dbFactory = factory ?? databaseFactory;
    final dbPath =
        path ?? join(await dbFactory.getDatabasesPath(), 'settings.db');
    final db = await dbFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(version: 1, onCreate: _onCreate),
    );
    return SqfliteSettingsStore._(db);
  }

  static const _table = 'settings';

  final Database _db;

  static Future<void> _onCreate(Database db, int version) => db.execute('''
      CREATE TABLE $_table (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');

  @override
  Future<Map<String, String>> load() async {
    final rows = await _db.query(_table);
    return {
      for (final row in rows) row['key']! as String: row['value']! as String,
    };
  }

  @override
  Future<void> save(Map<String, String> values) async {
    await _db.transaction((txn) async {
      final batch = txn.batch();
      for (final MapEntry(:key, :value) in values.entries) {
        batch.insert(
          _table,
          {'key': key, 'value': value},
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit(noResult: true);
    });
  }

  /// Closes the database. Only tests need this; the app keeps it open.
  Future<void> close() => _db.close();
}
