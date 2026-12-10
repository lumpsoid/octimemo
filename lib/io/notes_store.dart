import 'package:octimemo/models/note.dart';

/// Persistent notes storage.
///
/// Request/response only: no stream and no in-memory copy. What the screen
/// shows is the view's state; callers update it after a write succeeds.
/// Every future completes only after the write has landed, and a failed
/// write completes with an error.
abstract interface class NotesStore {
  /// The [count] newest notes (highest ids), oldest first.
  Future<List<Note>> loadNewest(int count);

  /// Every note with an id below [id], oldest first.
  Future<List<Note>> loadOlderThan(int id);

  /// Inserts [note], or replaces the stored note with the same id.
  Future<void> save(Note note);

  /// Deletes the note with [id]; a missing id is not an error.
  Future<void> delete(int id);

  /// Inserts [notes] in one transaction: all of them or none.
  Future<void> insertAll(List<Note> notes);
}
