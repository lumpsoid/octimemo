import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/io/sqflite_notes_store.dart';
import 'package:octimemo/models/note.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

void main() {
  sqfliteFfiInit();

  late SqfliteNotesStore store;

  setUp(() async {
    store = await SqfliteNotesStore.open(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
  });

  tearDown(() => store.close());

  /// Every note, oldest first: far more than the tests store.
  Future<List<Note>> all() => store.loadNewest(1000);

  test('a fresh database is empty', () async {
    expect(await all(), isEmpty);
  });

  test('loadNewest returns the newest notes, oldest first', () async {
    await store.insertAll([_note(3, 'c'), _note(1, 'a'), _note(2, 'b')]);
    expect(await store.loadNewest(2), [_note(2, 'b'), _note(3, 'c')]);
    expect(await store.loadNewest(0), isEmpty);
  });

  test('loadOlderThan returns the notes below an id, oldest first', () async {
    await store.insertAll([_note(3, 'c'), _note(1, 'a'), _note(2, 'b')]);
    expect(await store.loadOlderThan(3), [_note(1, 'a'), _note(2, 'b')]);
    expect(await store.loadOlderThan(1), isEmpty);
  });

  test('a deleted note saved again comes back under its id', () async {
    await store.insertAll([_note(1, 'a'), _note(2, 'b')]);
    await store.delete(1);
    await store.save(_note(1, 'a'));
    expect(await all(), [_note(1, 'a'), _note(2, 'b')]);
  });

  test('save inserts, and replaces a note with the same id', () async {
    await store.save(_note(2, 'b'));
    await store.save(_note(1, 'a'));
    expect(await all(), [_note(1, 'a'), _note(2, 'b')]);

    await store.save(_note(1, 'a edited'));
    expect(await all(), [_note(1, 'a edited'), _note(2, 'b')]);
  });

  test('delete removes only that note; a missing id is fine', () async {
    await store.insertAll([_note(1, 'a'), _note(2, 'b')]);

    await store.delete(1);
    await store.delete(42);

    expect(await all(), [_note(2, 'b')]);
  });

  test('insertAll adds every note', () async {
    await store.insertAll([_note(3, 'c'), _note(1, 'a'), _note(2, 'b')]);
    expect(
      await all(),
      [_note(1, 'a'), _note(2, 'b'), _note(3, 'c')],
    );
  });

  test('insertAll is all-or-nothing and its failure surfaces', () async {
    await store.save(_note(1, 'a'));

    await expectLater(
      store.insertAll([_note(2, 'b'), _note(1, 'duplicate id')]),
      throwsA(isA<DatabaseException>()),
    );
    expect(await all(), [_note(1, 'a')]);
  });

  test('a write on a closed database fails instead of passing silently',
      () async {
    await store.close();
    await expectLater(store.save(_note(1, 'a')), throwsA(anything));

    store = await SqfliteNotesStore.open(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
  });
}
