import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';

/// The notes some filters show, remembered so the next filters can start
/// from them: while a search is typed, each keystroke usually narrows the
/// last one, so it only scans the notes still shown, not all of them.
final class VisibleNotes {
  /// [all] narrowed by [filters], computed from scratch.
  VisibleNotes.of(IList<Note> all, NoteFilters filters)
      : this._(all, filters, filters.apply(all));

  const VisibleNotes._(this._all, this._filters, this.notes);

  final IList<Note> _all;
  final NoteFilters _filters;

  /// The notes that match the filters, in order.
  final IList<Note> notes;

  /// [all] narrowed by [filters], starting from [notes] when [all] is the
  /// same list as before and [filters] can only narrow the previous ones.
  VisibleNotes update(IList<Note> all, NoteFilters filters) {
    final sameNotes = identical(all, _all);
    if (sameNotes && filters == _filters) return this;
    final from = sameNotes && filters.narrows(_filters) ? notes : all;
    return VisibleNotes._(all, filters, filters.apply(from));
  }
}
