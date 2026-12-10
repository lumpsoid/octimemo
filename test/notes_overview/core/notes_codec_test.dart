import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

List<Note>? _decodedNotes(String content) =>
    switch (decodeNotesExport(content)) {
      DecodedNotes(:final notes) => notes,
      _ => null,
    };

void main() {
  group('encodeNotesExport', () {
    test('writes version 2 with plain note objects', () {
      final json = jsonDecode(utf8.decode(encodeNotesExport([_note(1, 'a')])));
      expect(json, {
        'version': 2,
        'notes': [
          {'id': 1, 'body': 'a', 'dateCreated': 1, 'dateModified': 1},
        ],
      });
    });

    test('round-trips through decodeNotesExport', () {
      final notes = [_note(1, 'a'), _note(2, 'multi\nline "quoted"')];
      final content = utf8.decode(encodeNotesExport(notes));
      expect(_decodedNotes(content), notes);
    });
  });

  group('decodeNotesExport', () {
    test('reads the legacy format (no version, each note a JSON string)', () {
      const file = r'{"notes":["{\"id\":7,\"body\":\"hi\",'
          r'\"dateCreated\":1,\"dateModified\":2}"]}';
      expect(
        _decodedNotes(file),
        [const Note(id: 7, body: 'hi', dateCreated: 1, dateModified: 2)],
      );
    });

    test('reads an empty export', () {
      expect(_decodedNotes('{"version":2,"notes":[]}'), isEmpty);
    });

    test('rejects an unknown version', () {
      expect(
        decodeNotesExport('{"version":3,"notes":[]}'),
        isA<UnsupportedExportVersion>().having((e) => e.version, 'version', 3),
      );
    });

    for (final (name, content) in [
      ('not JSON', 'not json'),
      ('a JSON list', '[]'),
      ('no notes key', '{"other":1}'),
      ('notes not a list', '{"version":2,"notes":{}}'),
      ('a note missing a field', '{"version":2,"notes":[{"id":1}]}'),
      (
        'a field of the wrong type',
        '{"version":2,"notes":[{"id":"1","body":"a",'
            '"dateCreated":1,"dateModified":1}]}',
      ),
      ('a v2 note given as a string', '{"version":2,"notes":["{}"]}'),
      ('a legacy note not a string', '{"notes":[{"id":1}]}'),
      ('a legacy note string not JSON', '{"notes":["nope"]}'),
    ]) {
      test('returns MalformedExport for $name', () {
        expect(decodeNotesExport(content), isA<MalformedExport>());
      });
    }
  });

  group('notesNotIn', () {
    test('keeps only ids not already present', () {
      expect(
        notesNotIn(
          [_note(1, 'x'), _note(3, 'c')],
          [_note(1, 'a'), _note(2, 'b')],
        ),
        [_note(3, 'c')],
      );
    });

    test('keeps the first of an id repeated in the incoming notes', () {
      expect(
        notesNotIn([_note(3, 'first'), _note(3, 'second')], []),
        [_note(3, 'first')],
      );
    });
  });
}
