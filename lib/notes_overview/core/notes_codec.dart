import 'dart:convert';
import 'dart:typed_data';

import 'package:octimemo/models/note.dart';

/// The export format version this app writes.
///
/// Version 2 is `{"version": 2, "notes": [{...}, ...]}`. Files without a
/// `version` key are the legacy format, where each note is a JSON-encoded
/// string inside `{"notes": [...]}`; they are still read.
const exportFormatVersion = 2;

/// The export file's name for an export made at [now].
String exportFileName(DateTime now) =>
    'notes_export_${now.year}-${now.month}-${now.day}.json';

/// Encodes [notes] as the export file's bytes, in the current format.
Uint8List encodeNotesExport(Iterable<Note> notes) => utf8.encode(
      jsonEncode({
        'version': exportFormatVersion,
        'notes': [for (final note in notes) _noteToJson(note)],
      }),
    );

/// The result of reading an export file.
sealed class DecodedExport {
  const DecodedExport();
}

/// The file was read; [notes] are in file order.
final class DecodedNotes extends DecodedExport {
  const DecodedNotes(this.notes);

  final List<Note> notes;
}

/// The file is not JSON, or not shaped like an export.
final class MalformedExport extends DecodedExport {
  const MalformedExport();
}

/// The file declares a format [version] this app cannot read.
final class UnsupportedExportVersion extends DecodedExport {
  const UnsupportedExportVersion(this.version);

  final Object? version;
}

/// Decodes an export file of any supported version. Never throws.
DecodedExport decodeNotesExport(String content) {
  final Object? json;
  try {
    json = jsonDecode(content);
  } on FormatException {
    return const MalformedExport();
  }
  return switch (json) {
    {'version': exportFormatVersion, 'notes': final List<Object?> items} =>
      _decodeAll(items, _noteFromJson),
    {'version': exportFormatVersion} => const MalformedExport(),
    {'version': final version} => UnsupportedExportVersion(version),
    {'notes': final List<Object?> items} => _decodeAll(items, _legacyNote),
    _ => const MalformedExport(),
  };
}

/// The notes from [incoming] to insert next to [existing]: those whose id is
/// not already stored, and only the first of any id repeated in [incoming].
List<Note> notesNotIn(Iterable<Note> incoming, Iterable<Note> existing) {
  final known = {for (final note in existing) note.id};
  return [
    for (final note in incoming)
      if (known.add(note.id)) note,
  ];
}

DecodedExport _decodeAll(List<Object?> items, Note? Function(Object?) read) {
  final notes = <Note>[];
  for (final item in items) {
    final note = read(item);
    if (note == null) return const MalformedExport();
    notes.add(note);
  }
  return DecodedNotes(notes);
}

Map<String, Object> _noteToJson(Note note) => {
      'id': note.id,
      'body': note.body,
      'dateCreated': note.dateCreated,
      'dateModified': note.dateModified,
    };

Note? _noteFromJson(Object? json) => switch (json) {
      {
        'id': final int id,
        'body': final String body,
        'dateCreated': final int dateCreated,
        'dateModified': final int dateModified,
      } =>
        Note(
          id: id,
          body: body,
          dateCreated: dateCreated,
          dateModified: dateModified,
        ),
      _ => null,
    };

Note? _legacyNote(Object? item) {
  if (item is! String) return null;
  try {
    return _noteFromJson(jsonDecode(item));
  } on FormatException {
    return null;
  }
}
