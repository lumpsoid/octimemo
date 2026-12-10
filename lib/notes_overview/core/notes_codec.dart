import 'dart:convert';
import 'dart:typed_data';

import 'package:octimemo/models/note.dart';

// Interim: the export format moved out of the store as-is (each note is a
// JSON string inside `{"notes": [...]}`). Task fcis-04 reworks this into
// error-returning pure functions.

/// Encodes [notes] as the export file's bytes.
Uint8List encodeNotesExport(Iterable<Note> notes) => utf8.encode(
      jsonEncode({'notes': notes.map((note) => note.toJson()).toList()}),
    );

/// Decodes an export file. Throws on malformed content.
List<Note> decodeNotesExport(String content) {
  final json = jsonDecode(content) as Map<String, dynamic>;
  final items = json['notes'] as List<dynamic>;
  return [
    for (final item in items)
      Note.fromJson(jsonDecode(item as String) as Map<String, dynamic>),
  ];
}

/// The notes from [incoming] whose id is not already in [existing].
List<Note> notesNotIn(Iterable<Note> incoming, Iterable<Note> existing) {
  final known = {for (final note in existing) note.id};
  return incoming.where((note) => !known.contains(note.id)).toList();
}
