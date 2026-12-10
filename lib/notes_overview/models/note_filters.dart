import 'package:equatable/equatable.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/note_filter.dart';

/// The active filters: at most one search query and one creation date,
/// combined with AND.
final class NoteFilters extends Equatable {
  const NoteFilters({this.query, this.date});

  final QueryFilter? query;
  final DateFilter? date;

  bool get isEmpty => query == null && date == null;

  /// An empty [query] removes the query filter.
  NoteFilters withQuery(String query) => NoteFilters(
        query: query.isEmpty ? null : QueryFilter(query),
        date: date,
      );

  NoteFilters withDate(DateTime date) =>
      NoteFilters(query: query, date: DateFilter(date));

  NoteFilters withoutDate() => NoteFilters(query: query);

  /// Whether [note] matches every active filter.
  bool matches(Note note) =>
      (query?.apply(note) ?? true) && (date?.apply(note) ?? true);

  /// The [notes] that match every active filter, in order.
  IList<Note> apply(IList<Note> notes) {
    if (isEmpty) return notes;
    return notes.where(matches).toIList();
  }

  /// Whether every note these filters match also matches [previous], so
  /// they can start from [previous]'s result instead of all notes.
  bool narrows(NoteFilters previous) {
    final previousQuery = previous.query;
    final queryNarrows =
        previousQuery == null || (query?.narrows(previousQuery) ?? false);
    final dateNarrows = previous.date == null || previous.date == date;
    return queryNarrows && dateNarrows;
  }

  @override
  List<Object?> get props => [query, date];
}
