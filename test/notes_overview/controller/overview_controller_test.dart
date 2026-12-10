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
  final micros = now.microsecondsSinceEpoch;
  final a = _note(1, 'alpha');
  final b = _note(2, 'beta');

  late FakeNotesStore store;
  late FakeClipboard clipboard;
  late FakeFiles files;
  late OverviewController controller;

  OverviewState state() => controller.state.value;

  setUp(() async {
    store = FakeNotesStore([a, b]);
    clipboard = FakeClipboard();
    files = FakeFiles();
    controller = OverviewController(
      notes: store,
      copyText: clipboard.copy,
      files: files,
      now: () => now,
    );
    await controller.load();
  });

  tearDown(() => controller.dispose());

  test('load reads the store', () {
    expect(state().status, OverviewStatus.ready);
    expect(state().notes, [a, b]);
  });

  test('load failure marks the state failed', () async {
    store.failLoad = true;
    await controller.load();
    expect(state().status, OverviewStatus.failed);
  });

  group('submit', () {
    test('adds a new note and clears the input', () async {
      controller.changeInput('new');
      expect(await controller.submit(), isA<Done>());

      final created = Note.create(body: 'new', now: now);
      expect(await store.loadAll(), [a, b, created]);
      expect(state().notes, [a, b, created]);
      expect(state().input, const Composing());
    });

    test('empty input saves nothing', () async {
      expect(await controller.submit(), isA<InputEmpty>());
      expect(await store.loadAll(), [a, b]);
    });

    test('edits a note in place', () async {
      controller
        ..startEdit(a)
        ..changeInput('changed');
      expect(await controller.submit(), isA<Done>());

      final edited =
          Note(id: 1, body: 'changed', dateCreated: 1, dateModified: micros);
      expect(await store.loadAll(), [edited, b]);
      expect(state().notes, [edited, b]);
      expect(state().input, const Composing());
    });

    test('a failed write keeps state and input', () async {
      controller.changeInput('new');
      store.failWrites = true;
      final before = state();

      expect(await controller.submit(), isA<ActionFailed>());
      expect(state(), before);
    });
  });

  test('cancelEdit clears the input', () {
    controller
      ..startEdit(a)
      ..cancelEdit();
    expect(state().input, const Composing());
  });

  group('delete and undo', () {
    test('removes the note from state at once, then from the store', () async {
      final pending = controller.delete(1);
      expect(state().notes, [b]); // before the store call finishes

      expect(await pending, isA<NoteDeleted>());
      expect(await store.loadAll(), [b]);
    });

    test('a failed delete puts the note back; nothing to undo', () async {
      store.failWrites = true;
      expect(await controller.delete(1), isA<ActionFailed>());
      expect(state().notes, [a, b]);
      expect(state().lastDeleted, isNull);
    });

    test('undo restores the note under a fresh id', () async {
      await controller.delete(1);
      expect(await controller.undoDelete(), isA<Done>());

      final restored =
          Note(id: micros, body: 'alpha', dateCreated: 1, dateModified: 1);
      expect(await store.loadAll(), [b, restored]);
      expect(state().notes, [b, restored]);
      expect(state().lastDeleted, isNull);
    });

    test('undo with nothing deleted does nothing', () async {
      expect(await controller.undoDelete(), isA<Done>());
      expect(await store.loadAll(), [a, b]);
    });

    test('a failed undo keeps it undoable', () async {
      await controller.delete(1);
      store.failWrites = true;
      expect(await controller.undoDelete(), isA<ActionFailed>());
      expect(state().notes, [b]);
      expect(state().lastDeleted, a);
    });
  });

  group('copy', () {
    test('puts the body on the clipboard', () async {
      expect(await controller.copy(a), isA<NoteCopied>());
      expect(clipboard.copied, ['alpha']);
    });

    test('failure', () async {
      clipboard.fail = true;
      expect(await controller.copy(a), isA<ActionFailed>());
    });
  });

  group('export', () {
    test('saves every note in the export format', () async {
      controller.changeQuery('beta'); // filters do not narrow export
      expect(
        await controller.export(dialogTitle: 't'),
        isA<NotesExported>(),
      );
      expect(files.saved.single.fileName, exportFileName(now));
      expect(
        decodeNotesExport(utf8.decode(files.saved.single.bytes)),
        isA<DecodedNotes>().having((d) => d.notes, 'notes', [a, b]),
      );
    });

    test('cancelled', () async {
      files.cancelSave = true;
      expect(await controller.export(dialogTitle: 't'), isA<Done>());
    });

    test('failure', () async {
      files.fail = true;
      expect(await controller.export(dialogTitle: 't'), isA<ActionFailed>());
    });
  });

  group('import', () {
    final c = _note(3, 'gamma');

    test('stores only notes not already there', () async {
      files.pickedText = utf8.decode(encodeNotesExport([a, c]));
      expect(
        await controller.import(dialogTitle: 't'),
        isA<NotesImported>().having((i) => i.count, 'count', 1),
      );
      expect(await store.loadAll(), [a, b, c]);
      expect(state().notes, [a, b, c]);
    });

    test('cancelled', () async {
      expect(await controller.import(dialogTitle: 't'), isA<Done>());
    });

    test('malformed file', () async {
      files.pickedText = 'not json';
      expect(
        await controller.import(dialogTitle: 't'),
        isA<BackupMalformed>(),
      );
      expect(await store.loadAll(), [a, b]);
    });

    test('unsupported version', () async {
      files.pickedText = '{"version":99,"notes":[]}';
      expect(
        await controller.import(dialogTitle: 't'),
        isA<BackupUnsupported>(),
      );
    });

    test('unreadable file', () async {
      files.fail = true;
      expect(await controller.import(dialogTitle: 't'), isA<ActionFailed>());
    });

    test('failed write keeps state', () async {
      files.pickedText = utf8.decode(encodeNotesExport([c]));
      store.failWrites = true;
      expect(await controller.import(dialogTitle: 't'), isA<ActionFailed>());
      expect(state().notes, [a, b]);
    });
  });

  test('filters, search and back go through state', () {
    controller
      ..openSearch()
      ..changeQuery('alp')
      ..selectDate(DateTime.fromMicrosecondsSinceEpoch(1));
    expect(state().canPop, isFalse);
    expect(state().visibleNotes, [a]);

    controller.back();
    expect(state().canPop, isTrue);
    expect(state().visibleNotes, [a, b]);
  });

  test('an IO call finishing after dispose does not throw', () async {
    controller.changeInput('late');
    final pending = controller.submit();
    controller.dispose();
    await pending;
    // Recreate so tearDown can dispose something live.
    controller = OverviewController(
      notes: store,
      copyText: clipboard.copy,
      files: files,
      now: () => now,
    );
  });
}
