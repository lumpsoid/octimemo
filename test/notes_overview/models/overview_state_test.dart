import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/models.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

/// [notes] loaded as a short newest page: every note there is.
OverviewState _loaded(List<Note> notes) =>
    const OverviewState().loadedNewest(notes, pageSize: notes.length + 1);

void main() {
  final now = DateTime.utc(2026, 12, 10, 9);
  final micros = now.microsecondsSinceEpoch;
  final a = _note(1, 'alpha');
  final b = _note(2, 'beta');
  final ready = _loaded([b, a]);

  group('loading', () {
    final c = _note(3, 'gamma');
    final d = _note(4, 'delta');
    // A full page of the two newest notes: older ones may follow.
    final partial = const OverviewState().loadedNewest([c, d], pageSize: 2);

    test('starts loading with nothing in it', () {
      const state = OverviewState();
      expect(state.load, const LoadingNotes());
      expect(state.notes, isEmpty);
      expect(state.input, const Composing());
    });

    test('a short newest page is every note, sorted by id', () {
      expect(ready.load, const AllLoaded());
      expect(ready.notes, [a, b]);
    });

    test('a newest page keeps notes already in id order', () {
      expect(_loaded([a, b]).notes, [a, b]);
    });

    test('an empty newest page is every note', () {
      expect(
        const OverviewState().loadedNewest([], pageSize: 2).load,
        const AllLoaded(),
      );
    });

    test('a full newest page loads the notes older than its oldest', () {
      expect(partial.load, const LoadingOlder(3));
      expect(partial.notes, [c, d]);
    });

    test('loadedOlder puts the older notes before the shown ones', () {
      final state = partial.loadedOlder([a, b]);
      expect(state.load, const AllLoaded());
      expect(state.notes, [a, b, c, d]);
    });

    test('loadedOlder keeps notes saved meanwhile, edits winning', () {
      final edited = c.copyWith(body: 'edited');
      final state = partial
          .withSaved(edited)
          // The clock went back: a new note below the page's oldest id.
          .withSaved(b)
          .loadedOlder([a, b.copyWith(body: 'stored')]);
      expect(state.notes, [a, b, edited, d]);
    });

    test('older notes failing keeps the shown ones and can be retried', () {
      final failed = partial.olderLoadFailed();
      expect(failed.load, const OlderFailed(3));
      expect(failed.notes, [c, d]);
      expect(failed.retryingOlder().load, const LoadingOlder(3));
    });

    test('olderLoadFailed and retryingOlder change only their state', () {
      expect(ready.olderLoadFailed(), ready);
      expect(partial.retryingOlder(), partial);
    });

    test('loadFailed', () {
      expect(const OverviewState().loadFailed().load, const LoadFailed());
    });

    test('retryingLoad starts over only after a failed load', () {
      expect(
        const OverviewState().loadFailed().retryingLoad().load,
        const LoadingNotes(),
      );
      expect(ready.retryingLoad(), ready);
    });
  });

  group('input', () {
    test('withInputText keeps the mode', () {
      expect(ready.withInputText('x').input, const Composing('x'));
      expect(
        ready.editing(a).withInputText('x').input,
        const Editing(noteId: 1, text: 'x'),
      );
    });

    test('editedNote is the note being edited', () {
      expect(ready.editedNote, isNull);
      expect(ready.editing(a).editedNote, a);
    });

    test('editing fills the input with the note', () {
      expect(ready.editing(a).input, const Editing(noteId: 1, text: 'alpha'));
    });

    test('withInputFinished goes back to an empty Composing', () {
      expect(ready.editing(a).withInputFinished().input, const Composing());
      expect(
        ready.withInputText('x').withInputFinished().input,
        const Composing(),
      );
    });

    test('compose, edit, cancel: the draft comes back', () {
      final editing = ready.withInputText('draft').editing(a);
      expect(
        editing.input,
        const Editing(noteId: 1, text: 'alpha', draft: 'draft'),
      );
      expect(editing.withInputFinished().input, const Composing('draft'));
    });

    test('compose, edit, save: the draft comes back', () {
      final state = ready.withInputText('draft').editing(a).withInputText('x');
      final saved = (state.submission(now) as SaveEdit).note;
      expect(
        state.withSaved(saved).withInputFinished().input,
        const Composing('draft'),
      );
    });

    test('deleting the edited note gives the draft back', () {
      expect(
        ready.withInputText('draft').editing(a).withRemoved(a).input,
        const Composing('draft'),
      );
    });

    test('editing the note already being edited keeps what was typed', () {
      final state = ready.editing(a).withInputText('typed');
      expect(state.editing(a), state);
      expect(state.editRequest(a), isA<StartEdit>());
    });

    test('edit to edit: the draft carries over, the old edit goes', () {
      expect(
        ready.withInputText('draft').editing(a).editing(b).input,
        const Editing(noteId: 2, text: 'beta', draft: 'draft'),
      );
    });

    test('editRequest asks only when an edit of another note changed', () {
      expect(ready.editRequest(a), isA<StartEdit>());
      expect(ready.withInputText('draft').editRequest(a), isA<StartEdit>());
      expect(ready.editing(a).editRequest(b), isA<StartEdit>());
      expect(
        ready.editing(a).withInputText('changed').editRequest(b),
        isA<EditDiscardsChanges>(),
      );
    });

    test('editRequest asks when the edited note is gone', () {
      final state = ready.editing(a).withRemoved(a).editing(a);
      expect(state.editRequest(b), isA<EditDiscardsChanges>());
    });
  });

  group('submission', () {
    test('empty text: nothing to submit', () {
      expect(ready.submission(now), isA<NothingToSubmit>());
      expect(
        ready.editing(a).withInputText('').submission(now),
        isA<NothingToSubmit>(),
      );
    });

    test('composing: a new note created at now', () {
      expect(
        ready.withInputText('new').submission(now),
        isA<SaveNote>().having(
          (s) => s.note,
          'note',
          Note.create(body: 'new', now: now),
        ),
      );
    });

    test('editing with unchanged text: nothing to save', () {
      expect(ready.editing(a).submission(now), isA<UnchangedNote>());
    });

    test('editing with new text: same id, modified at now', () {
      expect(
        ready.editing(a).withInputText('changed').submission(now),
        isA<SaveEdit>()
            .having(
              (s) => s.note,
              'note',
              Note(
                id: 1,
                body: 'changed',
                dateCreated: 1,
                dateModified: micros,
              ),
            )
            .having((s) => s.before, 'before', a),
      );
    });

    test('editing a note that is gone: saved as a new note', () {
      final state = ready.editing(a).withRemoved(a).editing(a);
      expect(
        state.withInputText('kept').submission(now),
        isA<SaveNote>().having(
          (s) => s.note,
          'note',
          Note.create(body: 'kept', now: now),
        ),
      );
    });
  });

  group('notes', () {
    test('withSaved adds in id order', () {
      final c = _note(3, 'gamma');
      final zero = _note(0, 'zero');
      expect(ready.withSaved(c).withSaved(zero).notes, [zero, a, b, c]);
    });

    test('withSaved inserts between existing notes', () {
      final c = _note(3, 'gamma');
      final state = _loaded([a, c]);
      expect(state.withSaved(b).notes, [a, b, c]);
    });

    test('withSaved replaces a note with the same id', () {
      final edited = a.copyWith(body: 'edited');
      expect(ready.withSaved(edited).notes, [edited, b]);
    });

    test('withSavedAll adds several', () {
      final c = _note(3, 'gamma');
      expect(_loaded([b]).withSavedAll([c, a]).notes, [
        a,
        b,
        c,
      ]);
    });

    test('withRemoved drops the note and keeps it for undo', () {
      final state = ready.withRemoved(a);
      expect(state.notes, [b]);
      expect(state.lastChange, DeletedNote(a));
    });

    test('withRemoved ends editing of that note only', () {
      expect(ready.editing(a).withRemoved(a).input, const Composing());
      expect(
        ready.editing(b).withRemoved(a).input,
        const Editing(noteId: 2, text: 'beta'),
      );
    });

    test('restoration: the deleted note as it was', () {
      expect(ready.restoration(), isNull);
      expect(ready.withRemoved(a).restoration(), a);
    });

    test('withRestored puts it back in its place; nothing left to undo', () {
      final removed = ready.withRemoved(a);
      final state = removed.withRestored(removed.restoration()!);
      expect(state.notes, [a, b]);
      expect(state.lastChange, const NothingToUndo());
    });

    test('withEdited keeps the old note for undo; undo puts it back', () {
      final edited = a.copyWith(body: 'edited');
      final state = ready.withEdited(edited, before: a);
      expect(state.notes, [edited, b]);
      expect(state.lastChange, EditedNote(a));
      expect(state.restoration(), a);
      expect(state.withRestored(a).notes, [a, b]);
      expect(state.withRestored(a).lastChange, const NothingToUndo());
    });

    test('a delete after an edit is what undo takes back', () {
      final edited = a.copyWith(body: 'edited');
      final state = ready.withEdited(edited, before: a).withRemoved(b);
      expect(state.restoration(), b);
    });

    test('noteById', () {
      expect(ready.noteById(2), b);
      expect(ready.noteById(9), isNull);
      expect(ready.noteById(0), isNull);
    });
  });

  group('filters, search and back', () {
    test('visibleNotes applies the filters', () {
      expect(ready.visibleNotes, [a, b]);
      expect(ready.withQuery('BET').visibleNotes, [b]);
    });

    test('canPop only with search closed and no filters', () {
      expect(ready.canPop, isTrue);
      expect(ready.withSearchOpen().canPop, isFalse);
      expect(ready.withQuery('x').canPop, isFalse);
      expect(ready.withDate(now).canPop, isFalse);
      expect(ready.withDate(now).withoutDate().canPop, isTrue);
    });

    test('closing search drops its query but keeps the date', () {
      final state = ready
          .withSearchOpen()
          .withQuery('x')
          .withDate(now)
          .withSearchClosed();
      expect(state.searchOpen, isFalse);
      expect(state.filters, const NoteFilters().withDate(now));
    });

    test('visibilityOf: hidden only when a filter misses the note', () {
      expect(ready.visibilityOf(a), isA<SavedShown>());
      expect(ready.withQuery('alp').visibilityOf(a), isA<SavedShown>());
      expect(ready.withQuery('zzz').visibilityOf(a), isA<SavedHidden>());
      expect(ready.withDate(now).visibilityOf(a), isA<SavedHidden>());
    });

    test('withoutFilters closes search and clears every filter', () {
      final state =
          ready.withSearchOpen().withQuery('x').withDate(now).withoutFilters();
      expect(state.searchOpen, isFalse);
      expect(state.filters.isEmpty, isTrue);
    });

    test('back closes search first, keeping the date filter', () {
      final state = ready.withSearchOpen().withQuery('x').withDate(now).back();
      expect(state.searchOpen, isFalse);
      expect(state.filters, NoteFilters(date: DateFilter(now)));
      expect(state.canPop, isFalse);

      final cleared = state.back();
      expect(cleared.filters.isEmpty, isTrue);
      expect(cleared.canPop, isTrue);
    });

    test('back with only search open closes it; then it may pop', () {
      final state = ready.withSearchOpen().withQuery('x').back();
      expect(state.searchOpen, isFalse);
      expect(state.filters.isEmpty, isTrue);
      expect(state.canPop, isTrue);
    });

    test('back with only a date filter clears it; then it may pop', () {
      final state = ready.withDate(now).back();
      expect(state.filters.isEmpty, isTrue);
      expect(state.canPop, isTrue);
    });
  });
}
