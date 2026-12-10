import 'package:equatable/equatable.dart';

/// What the always-visible input field is doing: writing a new note, or
/// editing an existing one.
sealed class InputMode extends Equatable {
  const InputMode();

  String get text;

  /// The same mode with the field's text replaced by [text].
  InputMode withText(String text);
}

/// Writing a new note.
final class Composing extends InputMode {
  const Composing([this.text = '']);

  @override
  final String text;

  @override
  Composing withText(String text) => Composing(text);

  @override
  List<Object> get props => [text];
}

/// Editing the note [noteId]; [text] is the field's current text.
final class Editing extends InputMode {
  const Editing({required this.noteId, required this.text});

  final int noteId;

  @override
  final String text;

  @override
  Editing withText(String text) => Editing(noteId: noteId, text: text);

  @override
  List<Object> get props => [noteId, text];
}
