import 'package:equatable/equatable.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/input_mode.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';
import 'package:octimemo/notes_overview/models/submission.dart';

enum OverviewStatus { loading, ready, failed }

/// Everything the overview screen shows. Immutable: every change is a
/// transition method returning a new state. Pure: no IO, no clock, no
/// Flutter.
final class OverviewState extends Equatable {
  const OverviewState({
    this.status = OverviewStatus.loading,
    this.notes = const IListConst([]),
    this.input = const Composing(),
    this.filters = const NoteFilters(),
    this.searchOpen = false,
    this.lastDeleted,
  });

  final OverviewStatus status;

  /// All stored notes, oldest first (ascending id).
  final IList<Note> notes;
  final InputMode input;
  final NoteFilters filters;
  final bool searchOpen;

  /// The note the last delete removed, for undo.
  final Note? lastDeleted;

  /// Whether a back gesture may leave the screen: only when there is nothing
  /// to close (search) or clear (filters) first.
  bool get canPop => !searchOpen && filters.isEmpty;

  /// The notes to show: [notes] narrowed by [filters], oldest first.
  IList<Note> get visibleNotes => filters.apply(notes);

  Note? noteById(int id) {
    final i = _lowerBound(id);
    return i < notes.length && notes[i].id == id ? notes[i] : null;
  }

  // Loading

  /// The store already returns notes in id order; sort only when not.
  OverviewState loaded(Iterable<Note> notes) {
    final list = notes.toIList();
    return _copy(
      status: OverviewStatus.ready,
      notes: _isSortedById(list) ? list : list.sort(_byId),
    );
  }

  OverviewState loadFailed() => _copy(status: OverviewStatus.failed);

  // Input

  OverviewState withInputText(String text) =>
      _copy(input: input.withText(text));

  OverviewState editing(Note note) =>
      _copy(input: Editing(noteId: note.id, text: note.body));

  OverviewState withInputCleared() => _copy(input: const Composing());

  /// What sending the input field's text should do at [now].
  Submission submission(DateTime now) {
    if (input.text.isEmpty) return const NothingToSubmit();
    return switch (input) {
      Composing(:final text) => SaveNote(Note.create(body: text, now: now)),
      Editing(:final noteId, :final text) => switch (noteById(noteId)) {
          // The note vanished while being edited: keep the text as a new note.
          null => SaveNote(Note.create(body: text, now: now)),
          final note when note.body == text => const UnchangedNote(),
          final note => SaveNote(note.edited(text, now)),
        },
    };
  }

  // Notes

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

  /// [note] deleted: gone from [notes], kept as [lastDeleted] for undo, and
  /// no longer being edited.
  OverviewState withRemoved(Note note) => _copy(
        notes: notes.removeWhere((other) => other.id == note.id),
        input: switch (input) {
          Editing(:final noteId) when noteId == note.id => const Composing(),
          _ => input,
        },
        lastDeleted: () => note,
      );

  /// The note undo would store at [now], or `null` when there is nothing to
  /// undo. It gets a fresh id, so it comes back as the newest note.
  Note? restoration(DateTime now) => lastDeleted?.rotateId(now);

  /// [note] (from [restoration]) stored again; nothing left to undo.
  OverviewState withRestored(Note note) =>
      withSaved(note)._copy(lastDeleted: () => null);

  // Filters and search

  OverviewState withQuery(String query) =>
      _copy(filters: filters.withQuery(query));

  OverviewState withDate(DateTime date) =>
      _copy(filters: filters.withDate(date));

  OverviewState withoutDate() => _copy(filters: filters.withoutDate());

  OverviewState withSearchOpen() => _copy(searchOpen: true);

  /// Search closed; its query goes with it.
  OverviewState withSearchClosed() =>
      _copy(searchOpen: false, filters: filters.withQuery(''));

  /// A back gesture that did not leave the screen: closes search and clears
  /// every filter.
  OverviewState back() =>
      _copy(searchOpen: false, filters: const NoteFilters());

  OverviewState _copy({
    OverviewStatus? status,
    IList<Note>? notes,
    InputMode? input,
    NoteFilters? filters,
    bool? searchOpen,
    Note? Function()? lastDeleted,
  }) =>
      OverviewState(
        status: status ?? this.status,
        notes: notes ?? this.notes,
        input: input ?? this.input,
        filters: filters ?? this.filters,
        searchOpen: searchOpen ?? this.searchOpen,
        lastDeleted: lastDeleted == null ? this.lastDeleted : lastDeleted(),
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

  static bool _isSortedById(IList<Note> notes) {
    for (var i = 1; i < notes.length; i++) {
      if (notes[i - 1].id > notes[i].id) return false;
    }
    return true;
  }

  static int _byId(Note a, Note b) => a.id.compareTo(b.id);

  @override
  List<Object?> get props =>
      [status, notes, input, filters, searchOpen, lastDeleted];
}
