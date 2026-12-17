import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/controller/controller.dart';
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
  late OverviewController controller;

  OverviewState state() => controller.state.value;

  setUp(() async {
    store = FakeNotesStore([a, b]);
    clipboard = FakeClipboard();
    controller = OverviewController(
      notes: store,
      copyText: clipboard.copy,
      now: () => now,
    );
    await controller.load();
  });

  tearDown(() => controller.dispose());

  test('load reads the store', () {
    expect(state().load, const AllLoaded());
    expect(state().notes, [a, b]);
  });

  test('load failure marks the state failed', () async {
    store.failLoad = true;
    await controller.load();
    expect(state().load, const LoadFailed());
  });

  group('more notes than the newest page', () {
    const pageSize = OverviewController.newestPageSize;
    // One note more than the newest page holds; the oldest has id 1.
    final many = [for (var i = 1; i <= pageSize + 1; i++) _note(i, '$i')];

    setUp(() async {
      controller.dispose();
      store = FakeNotesStore(many);
      controller = OverviewController(
        notes: store,
        copyText: clipboard.copy,
        now: () => now,
      );
    });

    /// Starts [OverviewController.load] and returns once the newest page
    /// shows, with the older notes held back until [release]s completes.
    Future<void> loadNewest(Completer<void> release) async {
      store.holdOlder = release.future;
      unawaited(controller.load());
      while (state().load is LoadingNotes) {
        await Future<void>.delayed(Duration.zero);
      }
    }

    test('shows the newest page, then every note', () async {
      final release = Completer<void>();
      await loadNewest(release);
      expect(state().load, const LoadingOlder(2));
      expect(state().notes, many.sublist(1));

      release.complete();
      await controller.retryOlder();
      expect(state().load, const AllLoaded());
      expect(state().notes, many);
    });

    test('changes made while older notes load are kept', () async {
      final release = Completer<void>();
      await loadNewest(release);
      controller
        ..changeQuery('note')
        ..changeInput('new');
      // Saved, though the query hides it.
      expect(await controller.submit(), isA<SavedButHidden>());

      release.complete();
      await controller.retryOlder();
      final created = Note.create(body: 'new', now: now);
      expect(state().notes, [...many, created]);
      expect(state().filters, isNot(const NoteFilters()));
    });

    test('older notes failing keep the newest; retry loads them', () async {
      store.failOlder = true;
      await controller.load();
      expect(state().load, const OlderFailed(2));
      expect(state().notes, many.sublist(1));

      store.failOlder = false;
      await controller.retryOlder();
      expect(state().notes, many);
    });

    test('everyNote waits for the older notes', () async {
      final release = Completer<void>();
      await loadNewest(release);
      final every = controller.everyNote();
      release.complete();
      expect(await every, many);
    });

    test('everyNote retries the older notes once they failed', () async {
      store.failOlder = true;
      await controller.load();
      store.failOlder = false;
      expect(await controller.everyNote(), many);
    });

    test('everyNote is null when the older notes still fail', () async {
      store.failOlder = true;
      await controller.load();
      expect(await controller.everyNote(), isNull);
    });
  });

  group('submit', () {
    test('adds a new note and clears the input', () async {
      controller.changeInput('new');
      expect(await controller.submit(), isA<Done>());

      final created = Note.create(body: 'new', now: now);
      expect(store.stored, [a, b, created]);
      expect(state().notes, [a, b, created]);
      expect(state().input, const Composing());
    });

    test('empty input saves nothing', () async {
      expect(await controller.submit(), isA<Done>());
      expect(store.stored, [a, b]);
    });

    test('edits a note in place', () async {
      controller
        ..startEdit(a)
        ..changeInput('changed');
      expect(await controller.submit(), isA<NoteEdited>());

      final edited =
          Note(id: 1, body: 'changed', dateCreated: 1, dateModified: micros);
      expect(store.stored, [edited, b]);
      expect(state().notes, [edited, b]);
      expect(state().input, const Composing());
    });

    test('undo after an edit restores the old note', () async {
      controller
        ..startEdit(a)
        ..changeInput('changed');
      await controller.submit();

      expect(await controller.undo(), isA<Done>());
      expect(store.stored, [a, b]);
      expect(state().notes, [a, b]);
    });

    test('a failed edit save keeps the edit and nothing to undo', () async {
      controller
        ..startEdit(a)
        ..changeInput('changed');
      store.failWrites = true;

      expect(
        await controller.submit(),
        isA<ActionFailed>()
            .having((o) => o.action, 'action', FailedAction.save),
      );
      expect(state().input, const Editing(noteId: 1, text: 'changed'));
      expect(state().lastChange, const NothingToUndo());
    });

    test('a new note the search hides says so', () async {
      controller
        ..openSearch()
        ..changeQuery('alp')
        ..changeInput('new');
      expect(await controller.submit(), isA<SavedButHidden>());

      controller.clearFilters();
      expect(state().searchOpen, isFalse);
      expect(state().visibleNotes.last.body, 'new');
    });

    test('a failed write keeps state and input', () async {
      controller.changeInput('new');
      store.failWrites = true;
      final before = state();

      expect(
        await controller.submit(),
        isA<ActionFailed>()
            .having((o) => o.action, 'action', FailedAction.save),
      );
      expect(state(), before);
    });
  });

  test('retryLoad loads again after a failed load, and only then', () async {
    store.failLoad = true;
    await controller.load();
    expect(state().load, const LoadFailed());

    store.failLoad = false;
    await controller.retryLoad();
    expect(state().load, const AllLoaded());
    expect(state().notes, [a, b]);

    store.failLoad = true;
    await controller.retryLoad();
    expect(state().load, const AllLoaded());
  });

  test('cancelEdit clears the input', () {
    controller
      ..startEdit(a)
      ..cancelEdit();
    expect(state().input, const Composing());
  });

  test('cancelEdit gives back the draft written before the edit', () {
    controller
      ..changeInput('draft')
      ..startEdit(a)
      ..cancelEdit();
    expect(state().input, const Composing('draft'));
  });

  test('startEdit over a changed edit asks; switchEdit drops it', () {
    controller
      ..startEdit(a)
      ..changeInput('changed');
    final before = state();

    expect(
      controller.startEdit(b),
      isA<UnsavedEdit>().having((o) => o.note, 'note', b),
    );
    expect(state(), before);

    controller.switchEdit(b);
    expect(state().input, const Editing(noteId: 2, text: 'beta'));
  });

  group('delete and undo', () {
    test('removes the note from state at once, then from the store', () async {
      final pending = controller.delete(1);
      expect(state().notes, [b]); // before the store call finishes

      expect(await pending, isA<NoteDeleted>());
      expect(store.stored, [b]);
    });

    test('a failed delete puts the note back; nothing to undo', () async {
      store.failWrites = true;
      expect(
        await controller.delete(1),
        isA<ActionFailed>()
            .having((o) => o.action, 'action', FailedAction.delete),
      );
      expect(state().notes, [a, b]);
      expect(state().lastChange, const NothingToUndo());
    });

    test('undo restores the note in its place', () async {
      await controller.delete(1);
      expect(await controller.undo(), isA<Done>());

      expect(store.stored, [a, b]);
      expect(state().notes, [a, b]);
      expect(state().lastChange, const NothingToUndo());
    });

    test('undo with nothing deleted does nothing', () async {
      expect(await controller.undo(), isA<Done>());
      expect(store.stored, [a, b]);
    });

    test('a failed undo keeps it undoable', () async {
      await controller.delete(1);
      store.failWrites = true;
      expect(
        await controller.undo(),
        isA<ActionFailed>()
            .having((o) => o.action, 'action', FailedAction.undo),
      );
      expect(state().notes, [b]);
      expect(state().lastChange, DeletedNote(a));
    });
  });

  group('copy', () {
    test('puts the body on the clipboard', () async {
      expect(await controller.copy(a), isA<NoteCopied>());
      expect(clipboard.copied, ['alpha']);
    });

    test('failure', () async {
      clipboard.fail = true;
      expect(
        await controller.copy(a),
        isA<ActionFailed>()
            .having((o) => o.action, 'action', FailedAction.copy),
      );
    });
  });

  group('importNotes', () {
    final c = _note(3, 'gamma');

    test('stores only notes not already there', () async {
      expect(await controller.importNotes([a, c, c]), 1);
      expect(store.stored, [a, b, c]);
      expect(state().notes, [a, b, c]);
    });

    test('a failed write keeps state', () async {
      store.failWrites = true;
      expect(await controller.importNotes([c]), isNull);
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
    expect(state().searchOpen, isFalse);
    expect(state().filters.date, isNotNull);
    expect(state().canPop, isFalse);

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
      now: () => now,
    );
  });
}
