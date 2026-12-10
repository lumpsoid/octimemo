import 'dart:typed_data';

import 'package:octimemo/deps.dart';
import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/models/note.dart';

/// In-memory [NotesStore]. Set [failWrites] to make every write throw.
final class FakeNotesStore implements NotesStore {
  FakeNotesStore([Iterable<Note> notes = const []])
      : _notes = {for (final note in notes) note.id: note};

  final Map<int, Note> _notes;
  bool failWrites = false;

  @override
  Future<List<Note>> loadAll() async =>
      (_notes.values.toList()..sort((a, b) => a.id.compareTo(b.id)));

  @override
  Future<void> save(Note note) async {
    _checkWrite();
    _notes[note.id] = note;
  }

  @override
  Future<void> delete(int id) async {
    _checkWrite();
    _notes.remove(id);
  }

  @override
  Future<void> insertAll(List<Note> notes) async {
    _checkWrite();
    if (notes.any((note) => _notes.containsKey(note.id))) {
      throw StateError('duplicate id');
    }
    for (final note in notes) {
      _notes[note.id] = note;
    }
  }

  void _checkWrite() {
    if (failWrites) throw StateError('write failed');
  }
}

/// Records what was copied; pass [copy] as a [CopyText].
final class FakeClipboard {
  final copied = <String>[];

  Future<void> copy(String text) async => copied.add(text);
}

/// Returns [pickedText] from [pickText] (null = user cancelled) and records
/// saved files.
final class FakeFiles implements FilesIo {
  FakeFiles({this.pickedText});

  String? pickedText;
  final saved = <({String fileName, Uint8List bytes})>[];

  @override
  Future<String?> pickText({
    required String dialogTitle,
    required List<String> extensions,
  }) async =>
      pickedText;

  @override
  Future<void> saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
  }) async =>
      saved.add((fileName: fileName, bytes: bytes));
}

/// Sets [Deps.current] to fakes and returns them; pass any to override.
Deps useFakeDeps({
  FakeNotesStore? notes,
  FakeClipboard? clipboard,
  FakeFiles? files,
  DateTime? now,
}) {
  final clock = now ?? DateTime.utc(2026, 12, 10);
  return Deps.current = Deps(
    notes: notes ?? FakeNotesStore(),
    copyText: (clipboard ?? FakeClipboard()).copy,
    files: files ?? FakeFiles(),
    now: () => clock,
  );
}
