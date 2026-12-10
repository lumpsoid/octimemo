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

  test('rotateId takes a new id from now and keeps the dates', () {
    const note = Note(id: 1, body: 'hi', dateCreated: 2, dateModified: 3);
    expect(
      note.rotateId(now),
      Note(id: micros, body: 'hi', dateCreated: 2, dateModified: 3),
    );
  });
}
