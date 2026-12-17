/// What asking to edit a note should do.
sealed class EditRequest {
  const EditRequest();
}

/// Nothing typed would be lost: start editing.
final class StartEdit extends EditRequest {
  const StartEdit();
}

/// Another note's edit holds unsaved text that starting this edit would
/// drop: ask first.
final class EditDiscardsChanges extends EditRequest {
  const EditDiscardsChanges();
}
