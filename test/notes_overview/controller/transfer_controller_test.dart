import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/controller/controller.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';
import 'package:octimemo/notes_overview/models/models.dart';

import '../../helpers/fakes.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

void main() {
  final now = DateTime.utc(2026, 12, 10, 9);
  final a = _note(1, 'alpha');
  final b = _note(2, 'beta');
  final c = _note(3, 'gamma');

  late FakeNotesStore store;
  late FakeFiles files;
  late OverviewController overview;
  late TransferController transfer;

  TransferStep step() => transfer.step.value;

  void build(FakeNotesStore notes) {
    store = notes;
    files = FakeFiles();
    overview = OverviewController(
      notes: store,
      copyText: FakeClipboard().copy,
      now: () => now,
    );
    transfer =
        TransferController(overview: overview, files: files, now: () => now);
  }

  tearDown(() {
    transfer.dispose();
    overview.dispose();
  });

  group('every note loaded', () {
    setUp(() async {
      build(FakeNotesStore([a, b]));
      await overview.load();
    });

    group('export', () {
      test('saves every note and says how many', () async {
        overview.changeQuery('beta'); // filters do not narrow export
        await transfer.export(dialogTitle: 't');
        expect(step(), Exported(fileName: exportFileName(now), count: 2));
        expect(files.saved.single.fileName, exportFileName(now));
        expect(
          decodeNotesExport(utf8.decode(files.saved.single.bytes)),
          isA<DecodedNotes>().having((d) => d.notes, 'notes', [a, b]),
        );
      });

      test('cancelled', () async {
        files.cancelSave = true;
        await transfer.export(dialogTitle: 't');
        expect(step(), const TransferCancelled());
      });

      test('failure', () async {
        files.fail = true;
        await transfer.export(dialogTitle: 't');
        expect(step(), const TransferFailed(TransferFailure.fileNotWritten));
      });
    });

    group('import', () {
      test('stores only notes not already there and counts both', () async {
        files.pickedText = utf8.decode(encodeNotesExport([a, c]));
        await transfer.import(dialogTitle: 't');
        expect(
          step(),
          isA<Imported>()
              .having((i) => i.fileName, 'fileName', 'backup.json')
              .having((i) => i.inFile, 'inFile', 2)
              .having((i) => i.added, 'added', 1)
              .having((i) => i.skipped, 'skipped', 1),
        );
        expect(store.stored, [a, b, c]);
        expect(overview.state.value.notes, [a, b, c]);
      });

      test('cancelled', () async {
        await transfer.import(dialogTitle: 't');
        expect(step(), const TransferCancelled());
      });

      test('malformed file', () async {
        files.pickedText = 'not json';
        await transfer.import(dialogTitle: 't');
        expect(step(), const TransferFailed(TransferFailure.backupMalformed));
        expect(store.stored, [a, b]);
      });

      test('unsupported version', () async {
        files.pickedText = '{"version":99,"notes":[]}';
        await transfer.import(dialogTitle: 't');
        expect(
          step(),
          const TransferFailed(TransferFailure.backupUnsupported),
        );
      });

      test('unreadable file', () async {
        files.fail = true;
        await transfer.import(dialogTitle: 't');
        expect(step(), const TransferFailed(TransferFailure.fileNotRead));
      });

      test('failed write keeps the notes as they were', () async {
        files.pickedText = utf8.decode(encodeNotesExport([c]));
        store.failWrites = true;
        await transfer.import(dialogTitle: 't');
        expect(step(), const TransferFailed(TransferFailure.notesNotStored));
        expect(overview.state.value.notes, [a, b]);
      });
    });
  });

  group('older notes still loading', () {
    const pageSize = OverviewController.newestPageSize;
    // One note more than the newest page holds; the oldest has id 1.
    final many = [for (var i = 1; i <= pageSize + 1; i++) _note(i, '$i')];
    final fresh = _note(pageSize + 2, 'fresh');
    late Completer<void> release;

    setUp(() async {
      build(FakeNotesStore(many));
      release = Completer<void>();
      store.holdOlder = release.future;
      unawaited(overview.load());
      while (overview.state.value.load is LoadingNotes) {
        await Future<void>.delayed(Duration.zero);
      }
    });

    test('export waits for them, then saves every note', () async {
      final exported = transfer.export(dialogTitle: 't');
      expect(step(), const WaitingForNotes());
      release.complete();
      await exported;
      expect(
        step(),
        Exported(fileName: exportFileName(now), count: many.length),
      );
    });

    test('import lets the user pick, then waits for them', () async {
      files.pickedText = utf8.decode(encodeNotesExport([many.first, fresh]));
      final imported = transfer.import(dialogTitle: 't');
      while (step() is ChoosingFile) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(step(), const WaitingForNotes());
      release.complete();
      await imported;
      expect(step(), isA<Imported>().having((i) => i.added, 'added', 1));
      expect(store.stored, [...many, fresh]);
    });

    test('a malformed file fails without waiting', () async {
      files.pickedText = 'not json';
      await transfer.import(dialogTitle: 't');
      expect(step(), const TransferFailed(TransferFailure.backupMalformed));
    });

    test('export and import do nothing when they fail to load', () async {
      store.failOlder = true;
      release.complete();
      await transfer.export(dialogTitle: 't');
      expect(step(), const TransferFailed(TransferFailure.notesNotLoaded));
      expect(files.saved, isEmpty);

      files.pickedText = utf8.decode(encodeNotesExport([fresh]));
      await transfer.import(dialogTitle: 't');
      expect(step(), const TransferFailed(TransferFailure.notesNotLoaded));
      expect(store.stored, many);
    });

    test('leaving the page while waiting stops the transfer', () async {
      files.pickedText = utf8.decode(encodeNotesExport([fresh]));
      final exported = transfer.export(dialogTitle: 't');
      final imported = transfer.import(dialogTitle: 't');
      await Future<void>.delayed(Duration.zero);
      transfer.dispose();
      release.complete();
      await (exported, imported).wait;
      expect(files.saved, isEmpty);
      expect(store.stored, many);
      // Recreate so tearDown can dispose something live.
      transfer = TransferController(
        overview: overview,
        files: files,
        now: () => now,
      );
    });
  });
}
