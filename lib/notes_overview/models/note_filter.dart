import 'package:flutter/foundation.dart';
import 'package:octimemo/models/note.dart';

// Base filter class
@immutable
sealed class NoteFilter {
  const NoteFilter();
  bool apply(Note note);

  // Optional: Add a unique ID to each filter for easier management
  String get id;
}

// Date filter
class DateFilter implements NoteFilter {
  /// Matches notes created on [date]'s local calendar day. The day's bounds
  /// are computed once here, so [apply] compares two ints per note.
  DateFilter(DateTime date)
      : date = DateTime(date.year, date.month, date.day),
        _start =
            DateTime(date.year, date.month, date.day).microsecondsSinceEpoch,
        _end = DateTime(date.year, date.month, date.day + 1)
            .microsecondsSinceEpoch;

  /// Midnight starting the matched day, local time.
  final DateTime date;
  final int _start;
  final int _end;

  @override
  bool apply(Note note) =>
      note.dateCreated >= _start && note.dateCreated < _end;

  @override
  String get id => 'date_${date.toIso8601String().split('T')[0]}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is DateFilter && _start == other._start;

  @override
  int get hashCode => _start.hashCode;
}

// Query filter
class QueryFilter implements NoteFilter {
  /// Matches notes whose body contains [query], ignoring case.
  QueryFilter(this.query) : _lowerQuery = query.toLowerCase();
  final String query;
  final String _lowerQuery;

  @override
  bool apply(Note note) => note.body.toLowerCase().contains(_lowerQuery);

  /// Whether every note this filter matches also matches [previous]: true
  /// when this query contains [previous]'s, ignoring case.
  bool narrows(QueryFilter previous) =>
      _lowerQuery.contains(previous._lowerQuery);

  @override
  String get id => 'query_$query';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is QueryFilter && query == other.query;

  @override
  int get hashCode => query.hashCode;
}
