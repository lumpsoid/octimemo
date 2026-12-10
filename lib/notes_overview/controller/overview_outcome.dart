/// What an `OverviewController` action ended in, for the page to tell the
/// user. The controller decides what happened; the page decides how it reads.
sealed class OverviewOutcome {
  const OverviewOutcome();
}

/// Nothing to tell the user.
final class Done extends OverviewOutcome {
  const Done();
}

/// Send was pressed on an empty input field.
final class InputEmpty extends OverviewOutcome {
  const InputEmpty();
}

/// A note was deleted; undo is available.
final class NoteDeleted extends OverviewOutcome {
  const NoteDeleted();
}

final class NoteCopied extends OverviewOutcome {
  const NoteCopied();
}

final class NotesExported extends OverviewOutcome {
  const NotesExported();
}

/// An import stored [count] new notes (0 when every note was already there).
final class NotesImported extends OverviewOutcome {
  const NotesImported(this.count);

  final int count;
}

/// The picked file is not a notes backup.
final class BackupMalformed extends OverviewOutcome {
  const BackupMalformed();
}

/// The picked backup was written by a newer app (unknown format version).
final class BackupUnsupported extends OverviewOutcome {
  const BackupUnsupported();
}

/// The older notes did not load, so an action that needs every note
/// (export, import) did nothing.
final class NotesNotLoaded extends OverviewOutcome {
  const NotesNotLoaded();
}

/// An IO call failed; state is as it was before the action.
final class ActionFailed extends OverviewOutcome {
  const ActionFailed();
}
