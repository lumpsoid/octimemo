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

  test('a fresh database is empty', () async {
    expect(await store.loadAll(), isEmpty);
  });

  test('save inserts, and replaces a note with the same id', () async {
    await store.save(_note(2, 'b'));
    await store.save(_note(1, 'a'));
    expect(await store.loadAll(), [_note(1, 'a'), _note(2, 'b')]);

    await store.save(_note(1, 'a edited'));
    expect(await store.loadAll(), [_note(1, 'a edited'), _note(2, 'b')]);
  });

  test('delete removes only that note; a missing id is fine', () async {
    await store.insertAll([_note(1, 'a'), _note(2, 'b')]);

    await store.delete(1);
    await store.delete(42);

    expect(await store.loadAll(), [_note(2, 'b')]);
  });

  test('insertAll adds every note', () async {
    await store.insertAll([_note(3, 'c'), _note(1, 'a'), _note(2, 'b')]);
    expect(
      await store.loadAll(),
      [_note(1, 'a'), _note(2, 'b'), _note(3, 'c')],
    );
  });

  test('insertAll is all-or-nothing and its failure surfaces', () async {
    await store.save(_note(1, 'a'));

    await expectLater(
      store.insertAll([_note(2, 'b'), _note(1, 'duplicate id')]),
      throwsA(isA<DatabaseException>()),
    );
    expect(await store.loadAll(), [_note(1, 'a')]);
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
