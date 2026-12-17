import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';

void main() {
  final now = DateTime.utc(2026, 12, 10, 8, 30);
  final micros = now.microsecondsSinceEpoch;

  test('Note.create takes its id and both dates from now', () {
    expect(
      Note.create(body: 'hi', now: now),
      Note(id: micros, body: 'hi', dateCreated: micros, dateModified: micros),
    );
  });
}
