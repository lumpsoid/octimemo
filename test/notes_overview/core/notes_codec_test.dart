import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

void main() {
  test('export round-trips through import', () {
    final notes = [_note(1, 'a'), _note(2, 'multi\nline "quoted"')];
    final bytes = encodeNotesExport(notes);
    expect(decodeNotesExport(utf8.decode(bytes)), notes);
  });

  test('reads the existing export format (each note a JSON string)', () {
    const file = r'{"notes":["{\"id\":7,\"body\":\"hi\",'
        r'\"dateCreated\":1,\"dateModified\":2}"]}';
    expect(
      decodeNotesExport(file),
      [const Note(id: 7, body: 'hi', dateCreated: 1, dateModified: 2)],
    );
  });

  test('notesNotIn keeps only ids not already present', () {
    expect(
      notesNotIn(
        [_note(1, 'x'), _note(3, 'c')],
        [_note(1, 'a'), _note(2, 'b')],
      ),
      [_note(3, 'c')],
    );
  });
}
