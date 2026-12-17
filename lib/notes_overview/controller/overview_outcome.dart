import 'package:octimemo/models/note.dart';

/// What an `OverviewController` action ended in, for the page to tell the
/// user. The controller decides what happened; the page decides how it reads.
sealed class OverviewOutcome {
  const OverviewOutcome();
}

/// Nothing to tell the user.
final class Done extends OverviewOutcome {
  const Done();
}

/// Editing [note] would drop unsaved changes to the note being edited:
/// the user decides (`OverviewController.switchEdit`).
final class UnsavedEdit extends OverviewOutcome {
  const UnsavedEdit(this.note);

  final Note note;
}

/// A note was saved, but search or the date filter hides it.
final class SavedButHidden extends OverviewOutcome {
  const SavedButHidden();
}

/// An edit was saved; undo is available.
final class NoteEdited extends OverviewOutcome {
  const NoteEdited();
}

/// A note was deleted; undo is available.
final class NoteDeleted extends OverviewOutcome {
  const NoteDeleted();
}

final class NoteCopied extends OverviewOutcome {
  const NoteCopied();
}

/// The IO call of [action] failed; state is as it was before the action.
final class ActionFailed extends OverviewOutcome {
  const ActionFailed(this.action);

  final FailedAction action;
}

/// Which action an [ActionFailed] is about, so the message can say what
/// failed and what to do next.
enum FailedAction {
  /// Saving a new note or an edit: the text stays in the field.
  save,

  /// Deleting: the note is back in the list.
  delete,

  /// Undoing a delete or an edit: it can still be undone.
  undo,

  /// Copying to the clipboard.
  copy,
}
