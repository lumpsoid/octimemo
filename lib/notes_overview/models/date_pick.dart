import 'package:octimemo/models/note.dart';

/// What the date filter's picker offers: the days from the oldest note to
/// the later of today and the newest note, opening on [initial], with
/// only days that hold a note (and [initial]) selectable.
final class DatePick {
  /// Built from [notes] at [now], opening on [active] (the filtered day)
  /// when there is one.
  factory DatePick(
    Iterable<Note> notes, {
    required DateTime now,
    DateTime? active,
  }) {
    final days = {for (final note in notes) _day(note.getDateCreated())};
    final today = _day(now);
    final newest = days.isEmpty ? today : days.reduce(_later);
    final last = _later(today, newest);
    final initial = active == null ? newest : _day(active);
    final oldest = days.isEmpty ? initial : days.reduce(_earlier);
    return DatePick._(
      first: _earlier(oldest, initial),
      last: _later(last, initial),
      initial: initial,
      days: days,
    );
  }

  const DatePick._({
    required this.first,
    required this.last,
    required this.initial,
    required Set<DateTime> days,
  }) : _days = days;

  final DateTime first;
  final DateTime last;

  /// The day the picker opens on: the active filter's, else the newest
  /// note's (today when there are none).
  final DateTime initial;

  final Set<DateTime> _days;

  /// Whether [day] can be picked: it holds a note, or it is [initial] (a
  /// picker must be able to select the day it opens on).
  bool selectable(DateTime day) =>
      _day(day) == initial || _days.contains(_day(day));

  static DateTime _day(DateTime time) =>
      DateTime(time.year, time.month, time.day);

  static DateTime _later(DateTime a, DateTime b) => a.isAfter(b) ? a : b;
  static DateTime _earlier(DateTime a, DateTime b) => a.isBefore(b) ? a : b;
}
