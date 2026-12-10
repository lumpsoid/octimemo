import 'package:octimemo/models/note.dart';

/// What sending the input field's text should do.
sealed class Submission {
  const Submission();
}

/// The field is empty: nothing to save.
final class NothingToSubmit extends Submission {
  const NothingToSubmit();
}

/// An edit that did not change the note's text: nothing to save, but the
/// edit is finished.
final class UnchangedNote extends Submission {
  const UnchangedNote();
}

/// Save [note]: a new note, or an edited one under its existing id.
final class SaveNote extends Submission {
  const SaveNote(this.note);

  final Note note;
}
