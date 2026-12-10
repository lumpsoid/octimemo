import 'dart:math';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';

/// Filters applied to the notes a few at a time, newest first, so the list
/// can show the newest matches at once and no frame waits for a whole scan.
/// Pure: [step] returns the next pass; whoever runs it picks how much to do
/// per frame.
final class FilterPass {
  /// A pass of [filters] over [all]. It continues [previous] when that ran
  /// the same filters over the same notes, and starts from [previous]'s
  /// matches when it finished over the same notes and [filters] can only
  /// narrow it; otherwise it scans all notes.
  factory FilterPass.start(
    IList<Note> all,
    NoteFilters filters, {
    FilterPass? previous,
  }) {
    if (previous != null && identical(previous.all, all)) {
      if (previous.filters == filters) return previous;
      if (previous.isDone && filters.narrows(previous.filters)) {
        return FilterPass._scanning(all, filters, previous);
      }
    }
    if (filters.isEmpty) return FilterPass._everything(all, filters);
    return FilterPass._scanning(all, filters, null);
  }

  /// Nothing checked yet: scans [source]'s matches, or [all] when null.
  FilterPass._scanning(IList<Note> all, NoteFilters filters, FilterPass? source)
      : this._(all, filters, source, 0, const IListConst([]), isDone: false);

  /// Empty filters: every note matches, nothing to scan.
  FilterPass._everything(IList<Note> all, NoteFilters filters)
      : this._(all, filters, null, 0, null, isDone: true);

  const FilterPass._(
    this.all,
    this.filters,
    this._source,
    this._scanned,
    this._matches, {
    required this.isDone,
  });

  /// Every note, oldest first.
  final IList<Note> all;
  final NoteFilters filters;

  /// The finished pass this one narrows, or null to scan [all].
  final FilterPass? _source;

  /// How many source notes, newest first, have been checked.
  final int _scanned;

  /// Matches so far, newest first; null when every note matches.
  final IList<Note>? _matches;

  int get _sourceLength => _source?.length ?? all.length;

  Note _sourceAt(int index) =>
      _source?.newest(index) ?? all[all.length - 1 - index];

  /// Whether every note has been checked: [length] is final.
  final bool isDone;

  /// How many matches were found so far.
  int get length => _matches?.length ?? all.length;

  /// The [index]th newest match so far.
  Note newest(int index) => _matches?[index] ?? all[all.length - 1 - index];

  /// This pass with up to [count] more notes checked, fewer if [enough]
  /// turns true first; it is asked every [checkEvery] notes, so whoever
  /// runs the pass can stop at a time budget without a clock in here.
  FilterPass step(
    int count, {
    bool Function()? enough,
    int checkEvery = 256,
  }) {
    final matches = _matches;
    if (matches == null || isDone) return this;
    final limit = min(_scanned + count, _sourceLength);
    final found = <Note>[];
    var end = _scanned;
    while (end < limit) {
      final chunkEnd = min(end + checkEvery, limit);
      for (; end < chunkEnd; end++) {
        final note = _sourceAt(end);
        if (filters.matches(note)) found.add(note);
      }
      if (enough?.call() ?? false) break;
    }
    final done = end == _sourceLength;
    return FilterPass._(
      all,
      filters,
      // A finished pass lets go of its source, so passes do not chain.
      done ? null : _source,
      end,
      // One append per step; flushed so reading it later stays cheap.
      matches.addAll(found).flush,
      isDone: done,
    );
  }
}
