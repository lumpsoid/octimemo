import 'dart:io';
import 'dart:typed_data';

import 'package:octimemo/deps.dart';
import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/io/settings_store.dart';
import 'package:octimemo/models/note.dart';

/// In-memory [NotesStore]. Set [failWrites] to make every write throw,
/// [failLoad] to make loading throw, and [failOlder] to make only
/// [loadOlderThan] throw. While [holdOlder] is set, [loadOlderThan] waits
/// for it.
final class FakeNotesStore implements NotesStore {
  FakeNotesStore([Iterable<Note> notes = const []])
      : _notes = {for (final note in notes) note.id: note};

  final Map<int, Note> _notes;
  bool failWrites = false;
  bool failLoad = false;
  bool failOlder = false;
  Future<void>? holdOlder;

  /// Every stored note, oldest first; for checking what a write left.
  List<Note> get stored =>
      _notes.values.toList()..sort((a, b) => a.id.compareTo(b.id));

  @override
  Future<List<Note>> loadNewest(int count) async {
    if (failLoad) throw const FileSystemException('load failed');
    final all = stored;
    return all.sublist(all.length - count.clamp(0, all.length));
  }

  @override
  Future<List<Note>> loadOlderThan(int id) async {
    await holdOlder;
    if (failLoad || failOlder) {
      throw const FileSystemException('load failed');
    }
    return stored.where((note) => note.id < id).toList();
  }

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
      throw const FileSystemException('duplicate id');
    }
    for (final note in notes) {
      _notes[note.id] = note;
    }
  }

  void _checkWrite() {
    if (failWrites) throw const FileSystemException('write failed');
  }
}

/// In-memory [SettingsStore]. Set [failLoad] or [failSave] to make that
/// call throw. While [holdSave] is set, [save] waits for it.
final class FakeSettingsStore implements SettingsStore {
  FakeSettingsStore([Map<String, String> stored = const {}])
      : stored = {...stored};

  final Map<String, String> stored;
  bool failLoad = false;
  bool failSave = false;
  Future<void>? holdSave;

  @override
  Future<Map<String, String>> load() async {
    if (failLoad) throw const FileSystemException('load failed');
    return {...stored};
  }

  @override
  Future<void> save(Map<String, String> values) async {
    await holdSave;
    if (failSave) throw const FileSystemException('save failed');
    stored.addAll(values);
  }
}

/// Records what was copied; pass [copy] as a [CopyText]. Set [fail] to make
/// copying throw.
final class FakeClipboard {
  final copied = <String>[];
  bool fail = false;

  Future<void> copy(String text) async {
    if (fail) throw const FileSystemException('fake failure');
    copied.add(text);
  }
}

/// Returns [pickedText] as the file [pickedName] from [pickText] (null text =
/// user cancelled) and records saved files; [cancelSave] makes the save
/// dialog cancel. Set [fail] to make every call throw. While [holdPick] is
/// set, [pickText] waits for it.
final class FakeFiles implements FilesIo {
  FakeFiles({this.pickedText});

  String? pickedText;
  String pickedName = 'backup.json';
  Future<void>? holdPick;
  bool cancelSave = false;
  bool fail = false;
  final saved = <({String fileName, Uint8List bytes})>[];

  @override
  Future<PickedText?> pickText({
    required String dialogTitle,
    required List<String> extensions,
  }) async {
    await holdPick;
    if (fail) throw const FileSystemException('fake failure');
    final text = pickedText;
    return text == null ? null : (name: pickedName, text: text);
  }

  /// Returns the asked-for name, as a real save does when the name is free.
  @override
  Future<String?> saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
  }) async {
    if (fail) throw const FileSystemException('fake failure');
    if (cancelSave) return null;
    saved.add((fileName: fileName, bytes: bytes));
    return fileName;
  }
}

/// Sets [Deps.current] to fakes and returns them; pass any to override.
Deps useFakeDeps({
  FakeNotesStore? notes,
  FakeSettingsStore? settings,
  FakeClipboard? clipboard,
  FakeFiles? files,
  DateTime? now,
}) {
  final clock = now ?? DateTime.utc(2026, 12, 10);
  return Deps.current = Deps(
    notes: notes ?? FakeNotesStore(),
    settings: settings ?? FakeSettingsStore(),
    copyText: (clipboard ?? FakeClipboard()).copy,
    files: files ?? FakeFiles(),
    now: () => clock,
  );
}
