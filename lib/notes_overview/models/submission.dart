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

/// Save [note]: a new note, or one whose edited note is gone.
final class SaveNote extends Submission {
  const SaveNote(this.note);

  final Note note;
}

/// Save [note], an edit of [before] under the same id.
final class SaveEdit extends Submission {
  const SaveEdit(this.note, {required this.before});

  final Note note;
  final Note before;
}
