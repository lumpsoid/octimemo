import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/io/settings_store.dart';

/// The app's IO borders, built once per entry point (each flavor's `main`, or
/// a test) and assigned to [current] before `runApp`.
///
/// Holds only abstractions: no controllers, no view state. A page reads
/// [current] once to build its controller; widgets never touch it.
final class Deps {
  const Deps({
    required this.notes,
    required this.settings,
    required this.copyText,
    required this.files,
    required this.now,
  });

  static late Deps current;

  final NotesStore notes;
  final SettingsStore settings;
  final CopyText copyText;
  final FilesIo files;

  /// The clock. The only place that reads it; pure code takes `now` as data.
  final DateTime Function() now;
}
