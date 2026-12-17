import 'package:equatable/equatable.dart';
import 'package:octimemo/models/note.dart';

/// The last change to the notes that undo can take back.
sealed class UndoableChange extends Equatable {
  const UndoableChange();

  /// The note undo stores to take the change back; `null` when there is
  /// nothing to undo.
  Note? get restoration;
}

final class NothingToUndo extends UndoableChange {
  const NothingToUndo();

  @override
  Note? get restoration => null;

  @override
  List<Object?> get props => [];
}

/// [note] was deleted: undo stores it again under its own id, so it comes
/// back where it was (its row is gone, so the id is free).
final class DeletedNote extends UndoableChange {
  const DeletedNote(this.note);

  final Note note;

  @override
  Note get restoration => note;

  @override
  List<Object?> get props => [note];
}

/// A note was edited; [before] is how it was. Undo stores [before] over
/// the edit.
final class EditedNote extends UndoableChange {
  const EditedNote(this.before);

  final Note before;

  @override
  Note get restoration => before;

  @override
  List<Object?> get props => [before];
}
