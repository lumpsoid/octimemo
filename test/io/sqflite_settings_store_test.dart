import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/io/sqflite_settings_store.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  late SqfliteSettingsStore store;

  setUp(() async {
    store = await SqfliteSettingsStore.open(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
  });

  tearDown(() => store.close());

  test('a fresh database has no values', () async {
    expect(await store.load(), isEmpty);
  });

  test('save stores values and replaces those with the same key', () async {
    await store.save({'theme': 'dark', 'language': 'de'});
    await store.save({'theme': 'black'});

    expect(await store.load(), {'theme': 'black', 'language': 'de'});
  });
}
