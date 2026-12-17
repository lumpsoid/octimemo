import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/models.dart';

Note _on(DateTime created) => Note.create(body: 'x', now: created);

void main() {
  final now = DateTime(2026, 12, 10, 9);
  final today = DateTime(2026, 12, 10);
  final old = DateTime(2020, 3, 4, 15, 30);
  final recent = DateTime(2026, 12, 3, 8);

  test('spans the oldest note to today, opening on the newest note', () {
    final pick = DatePick([_on(old), _on(recent)], now: now);
    expect(pick.first, DateTime(2020, 3, 4));
    expect(pick.last, today);
    expect(pick.initial, DateTime(2026, 12, 3));
  });

  test('opens on the active day', () {
    final pick = DatePick([_on(old), _on(recent)], now: now, active: old);
    expect(pick.initial, DateTime(2020, 3, 4));
  });

  test('only days with a note, and the opening day, are selectable', () {
    final pick = DatePick([_on(old), _on(recent)], now: now);
    expect(pick.selectable(DateTime(2020, 3, 4)), isTrue);
    expect(pick.selectable(DateTime(2026, 12, 3)), isTrue);
    expect(pick.selectable(DateTime(2026, 12, 4)), isFalse);
    expect(pick.selectable(today), isFalse);
  });

  test('a note dated after today extends the range', () {
    final future = DateTime(2027, 1, 2);
    final pick = DatePick([_on(future)], now: now);
    expect(pick.last, future);
    expect(pick.first, future);
  });

  test('an active day with no note left stays in range and selectable', () {
    final empty = DateTime(2019, 5, 6);
    final pick = DatePick([_on(recent)], now: now, active: empty);
    expect(pick.first, empty);
    expect(pick.initial, empty);
    expect(pick.selectable(empty), isTrue);
  });

  test('no notes: today only', () {
    final pick = DatePick(const [], now: now);
    expect(pick.first, today);
    expect(pick.last, today);
    expect(pick.initial, today);
    expect(pick.selectable(today), isTrue);
  });
}
