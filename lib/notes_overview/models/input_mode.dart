import 'package:equatable/equatable.dart';

/// What the always-visible input field is doing: writing a new note, or
/// editing an existing one.
sealed class InputMode extends Equatable {
  const InputMode();

  String get text;

  /// Whether Send has anything to save.
  bool get canSubmit => text.isNotEmpty;

  /// The same mode with the field's text replaced by [text].
  InputMode withText(String text);

  /// The input once the current note is saved or given up: an edit hands
  /// back the draft it kept, a new note leaves an empty field.
  Composing finished();
}

/// Writing a new note.
final class Composing extends InputMode {
  const Composing([this.text = '']);

  @override
  final String text;

  @override
  Composing withText(String text) => Composing(text);

  @override
  Composing finished() => const Composing();

  @override
  List<Object> get props => [text];
}

/// Editing the note [noteId]; [text] is the field's current text. [draft]
/// is the new note being written when the edit started, given back when
/// the edit ends.
final class Editing extends InputMode {
  const Editing({required this.noteId, required this.text, this.draft = ''});

  final int noteId;

  @override
  final String text;

  final String draft;

  @override
  Editing withText(String text) =>
      Editing(noteId: noteId, text: text, draft: draft);

  @override
  Composing finished() => Composing(draft);

  @override
  List<Object> get props => [noteId, text, draft];
}
