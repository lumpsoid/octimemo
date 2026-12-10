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
  const DateFilter(this.date);
  final DateTime date;

  @override
  bool apply(Note note) {
    return _isSameDate(note.getDateCreated(), date);
  }

  bool _isSameDate(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  String get id => 'date_${date.toIso8601String().split('T')[0]}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateFilter &&
          runtimeType == other.runtimeType &&
          _isSameDate(date, other.date);

  @override
  int get hashCode =>
      date.day.hashCode ^ date.month.hashCode ^ date.year.hashCode;
}

// Query filter
class QueryFilter implements NoteFilter {
  const QueryFilter(this.query);
  final String query;

  @override
  bool apply(Note note) {
    return note.body.toLowerCase().contains(query.toLowerCase());
  }

  @override
  String get id => 'query_$query';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QueryFilter &&
          runtimeType == other.runtimeType &&
          query == other.query;

  @override
  int get hashCode => query.hashCode;
}
