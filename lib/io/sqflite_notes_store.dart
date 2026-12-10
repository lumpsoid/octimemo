import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/models/note.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// [NotesStore] backed by the sqflite `notes` table.
final class SqfliteNotesStore implements NotesStore {
  SqfliteNotesStore._(this._db);

  /// Opens (creating on first run) the notes database.
  ///
  /// [factory] and [path] exist for tests: pass `databaseFactoryFfi` and
  /// `inMemoryDatabasePath` to run without a device.
  static Future<SqfliteNotesStore> open({
    DatabaseFactory? factory,
    String? path,
  }) async {
    final dbFactory = factory ?? databaseFactory;
    final dbPath = path ?? join(await dbFactory.getDatabasesPath(), 'notes.db');
    final db = await dbFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(version: 1, onCreate: _onCreate),
    );
    return SqfliteNotesStore._(db);
  }

  static const _table = 'notes';

  final Database _db;

  static Future<void> _onCreate(Database db, int version) => db.execute('''
      CREATE TABLE $_table (
        id INTEGER PRIMARY KEY,
        body TEXT,
        date_created INTEGER,
        date_modified INTEGER
      )
    ''');

  @override
  Future<List<Note>> loadNewest(int count) async {
    final rows = await _db.query(_table, orderBy: 'id DESC', limit: count);
    return rows.reversed.map(Note.fromDb).toList();
  }

  @override
  Future<List<Note>> loadOlderThan(int id) async {
    final rows = await _db.query(
      _table,
      where: 'id < ?',
      whereArgs: [id],
      orderBy: 'id',
    );
    return rows.map(Note.fromDb).toList();
  }

  // Every method is `async` on purpose: sqflite throws some errors (e.g. a
  // closed database) synchronously, and the NotesStore contract is that a
  // failed write fails the returned future.

  @override
  Future<void> save(Note note) async {
    await _db.insert(
      _table,
      note.toDb(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> delete(int id) async {
    await _db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> insertAll(List<Note> notes) async {
    await _db.transaction((txn) async {
      final batch = txn.batch();
      for (final note in notes) {
        batch.insert(_table, note.toDb());
      }
      await batch.commit(noResult: true);
    });
  }

  /// Closes the database. Only tests need this; the app keeps it open.
  Future<void> close() => _db.close();
}
