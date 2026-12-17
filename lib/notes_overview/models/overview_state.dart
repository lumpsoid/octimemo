import 'package:equatable/equatable.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/date_pick.dart';
import 'package:octimemo/notes_overview/models/edit_request.dart';
import 'package:octimemo/notes_overview/models/input_mode.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';
import 'package:octimemo/notes_overview/models/notes_load.dart';
import 'package:octimemo/notes_overview/models/save_visibility.dart';
import 'package:octimemo/notes_overview/models/submission.dart';
import 'package:octimemo/notes_overview/models/undoable_change.dart';

/// Everything the overview screen shows. Immutable: every change is a
/// transition method returning a new state. Pure: no IO, no clock, no
/// Flutter.
final class OverviewState extends Equatable {
  const OverviewState({
    this.load = const LoadingNotes(),
    this.notes = const IListConst([]),
    this.input = const Composing(),
    this.filters = const NoteFilters(),
    this.searchOpen = false,
    this.lastChange = const NothingToUndo(),
  });

  final NotesLoad load;

  /// The loaded notes, oldest first (ascending id): every stored note once
  /// [load] is [AllLoaded].
  final IList<Note> notes;
  final InputMode input;
  final NoteFilters filters;
  final bool searchOpen;

  /// What undo would take back.
  final UndoableChange lastChange;

  /// Whether a back gesture may leave the screen: only when there is nothing
  /// to close (search) or clear (filters) first.
  bool get canPop => !searchOpen && filters.isEmpty;

  /// The notes to show: [notes] narrowed by [filters], oldest first.
  IList<Note> get visibleNotes => filters.apply(notes);

  /// Whether [notes] holds every stored note.
  bool get hasEveryNote => load is AllLoaded;

  /// The note the input is editing, while it is loaded.
  Note? get editedNote => switch (input) {
        Editing(:final noteId) => noteById(noteId),
        Composing() => null,
      };

  Note? noteById(int id) {
    final i = _lowerBound(id);
    return i < notes.length && notes[i].id == id ? notes[i] : null;
  }

  // Loading

  /// The newest notes loaded, asked for as [pageSize] notes. A full page
  /// may have older notes behind it, so they load next; a short one is
  /// every note there is.
  OverviewState loadedNewest(Iterable<Note> page, {required int pageSize}) {
    final notes = _sorted(page);
    return _copy(
      load: notes.isEmpty || notes.length < pageSize
          ? const AllLoaded()
          : LoadingOlder(notes.first.id),
      notes: notes,
    );
  }

  /// The notes older than the newest page loaded: every note is here now.
  /// Where a note is both shown and in [older], the shown one wins: it may
  /// have been edited since.
  OverviewState loadedOlder(Iterable<Note> older) {
    final sorted = _sorted(older);
    if (sorted.isEmpty || notes.isEmpty || sorted.last.id < notes.first.id) {
      return _copy(load: const AllLoaded(), notes: sorted.addAll(notes));
    }
    // A note got an id below the page's oldest while older notes loaded
    // (the clock went back): merge instead of prepending.
    final shown = {for (final note in notes) note.id};
    return _copy(
      load: const AllLoaded(),
      notes: sorted
          .where((note) => !shown.contains(note.id))
          .toIList()
          .addAll(notes)
          .sort(_byId),
    );
  }

  OverviewState loadFailed() => _copy(load: const LoadFailed());

  /// Loading again after it failed; any other load stays as it is.
  OverviewState retryingLoad() => switch (load) {
        LoadFailed() => _copy(load: const LoadingNotes()),
        _ => this,
      };

  /// The older notes failed to load; the newest stay shown.
  OverviewState olderLoadFailed() => switch (load) {
        LoadingOlder(:final olderThan) => _copy(load: OlderFailed(olderThan)),
        _ => this,
      };

  /// Loading the older notes again after it failed.
  OverviewState retryingOlder() => switch (load) {
        OlderFailed(:final olderThan) => _copy(load: LoadingOlder(olderThan)),
        _ => this,
      };

  // Input

  OverviewState withInputText(String text) =>
      _copy(input: input.withText(text));

  /// What asking to edit [note] should do: an open edit of another note
  /// whose text differs from what is stored would lose that text.
  EditRequest editRequest(Note note) => switch (input) {
        Editing(:final noteId, :final text)
            when noteId != note.id && noteById(noteId)?.body != text =>
          const EditDiscardsChanges(),
        _ => const StartEdit(),
      };

  /// [note] in the input for editing. The new note being written stays as
  /// the edit's draft; an open edit of another note is dropped (see
  /// [editRequest]); an open edit of [note] itself is kept as typed.
  OverviewState editing(Note note) => switch (input) {
        Editing(:final noteId) when noteId == note.id => this,
        Editing(:final draft) || Composing(text: final draft) => _copy(
            input: Editing(noteId: note.id, text: note.body, draft: draft),
          ),
      };

  /// The note in the input saved or given up (see [InputMode.finished]).
  OverviewState withInputFinished() => _copy(input: input.finished());

  /// What sending the input field's text should do at [now].
  Submission submission(DateTime now) {
    if (!input.canSubmit) return const NothingToSubmit();
    return switch (input) {
      Composing(:final text) => SaveNote(Note.create(body: text, now: now)),
      Editing(:final noteId, :final text) => switch (noteById(noteId)) {
          // The note vanished while being edited: keep the text as a new note.
          null => SaveNote(Note.create(body: text, now: now)),
          final note when note.body == text => const UnchangedNote(),
          final note => SaveEdit(note.edited(text, now), before: note),
        },
    };
  }

  // Notes

  /// Whether [note], once saved, shows under the active filters.
  SaveVisibility visibilityOf(Note note) =>
      filters.matches(note) ? const SavedShown() : const SavedHidden();

  /// [note] stored: replaces the note with its id, or adds it in id order.
  /// No sort: a new note has the largest id, so it is appended; an edited
  /// one is replaced in place.
  OverviewState withSaved(Note note) {
    if (notes.isEmpty || note.id > notes.last.id) {
      return _copy(notes: notes.add(note));
    }
    final i = _lowerBound(note.id);
    return _copy(
      notes: i < notes.length && notes[i].id == note.id
          ? notes.replace(i, note)
          : notes.insert(i, note),
    );
  }

  /// Several notes stored at once (an import): ids may land anywhere.
  OverviewState withSavedAll(Iterable<Note> saved) {
    final ids = {for (final note in saved) note.id};
    return _copy(
      notes: notes
          .where((note) => !ids.contains(note.id))
          .toIList()
          .addAll(saved)
          .sort(_byId),
    );
  }

  /// [edited] (from [SaveEdit]) stored over [before]; undo can bring
  /// [before] back.
  OverviewState withEdited(Note edited, {required Note before}) =>
      withSaved(edited)._copy(lastChange: EditedNote(before));

  /// [note] deleted: gone from [notes], kept in [lastChange] for undo, and
  /// no longer being edited.
  OverviewState withRemoved(Note note) => _copy(
        notes: notes.removeWhere((other) => other.id == note.id),
        input: switch (input) {
          Editing(:final noteId) when noteId == note.id => input.finished(),
          _ => input,
        },
        lastChange: DeletedNote(note),
      );

  /// The note undo would store, or `null` when there is nothing to undo.
  Note? restoration() => lastChange.restoration;

  /// [note] (from [restoration]) stored again; nothing left to undo.
  OverviewState withRestored(Note note) =>
      withSaved(note)._copy(lastChange: const NothingToUndo());

  // Filters and search

  OverviewState withQuery(String query) =>
      _copy(filters: filters.withQuery(query));

  OverviewState withDate(DateTime date) =>
      _copy(filters: filters.withDate(date));

  OverviewState withoutDate() => _copy(filters: filters.withoutDate());

  /// What the date filter's picker offers at [now].
  DatePick datePick(DateTime now) =>
      DatePick(notes, now: now, active: filters.date?.date);

  OverviewState withSearchOpen() => _copy(searchOpen: true);

  /// Search closed; its query goes with it.
  OverviewState withSearchClosed() =>
      _copy(searchOpen: false, filters: filters.withQuery(''));

  /// Search closed and every filter cleared: every note shows.
  OverviewState withoutFilters() =>
      _copy(searchOpen: false, filters: const NoteFilters());

  /// A back gesture that did not leave the screen: undoes one layer, the
  /// last one put on. Search closes first (its query goes with it), then
  /// the date filter clears; the next back leaves.
  OverviewState back() => searchOpen ? withSearchClosed() : withoutDate();

  OverviewState _copy({
    NotesLoad? load,
    IList<Note>? notes,
    InputMode? input,
    NoteFilters? filters,
    bool? searchOpen,
    UndoableChange? lastChange,
  }) =>
      OverviewState(
        load: load ?? this.load,
        notes: notes ?? this.notes,
        input: input ?? this.input,
        filters: filters ?? this.filters,
        searchOpen: searchOpen ?? this.searchOpen,
        lastChange: lastChange ?? this.lastChange,
      );

  /// The index of the first note whose id is not below [id].
  int _lowerBound(int id) {
    var low = 0;
    var high = notes.length;
    while (low < high) {
      final mid = (low + high) >> 1;
      if (notes[mid].id < id) {
        low = mid + 1;
      } else {
        high = mid;
      }
    }
    return low;
  }

  /// The store returns notes in id order; sort only when they are not.
  static IList<Note> _sorted(Iterable<Note> notes) {
    final list = notes.toIList();
    return _isSortedById(list) ? list : list.sort(_byId);
  }

  static bool _isSortedById(IList<Note> notes) {
    for (var i = 1; i < notes.length; i++) {
      if (notes[i - 1].id > notes[i].id) return false;
    }
    return true;
  }

  static int _byId(Note a, Note b) => a.id.compareTo(b.id);

  @override
  List<Object?> get props =>
      [load, notes, input, filters, searchOpen, lastChange];
}
