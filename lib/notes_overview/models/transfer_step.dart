import 'package:equatable/equatable.dart';

/// How far an export or import has got, for the transfer page to show.
///
/// An export goes [WaitingForNotes] (only while older notes load), then
/// [ChoosingFile], then [Exported]. An import goes [ChoosingFile], then
/// [WaitingForNotes] (only while older notes load), [Importing], then
/// [Imported]. Either may end in [TransferCancelled] or [TransferFailed]
/// instead.
sealed class TransferStep extends Equatable {
  const TransferStep();

  @override
  List<Object?> get props => [];
}

/// The system file dialog is open.
final class ChoosingFile extends TransferStep {
  const ChoosingFile();
}

/// The older notes are still loading; the transfer goes on once they are
/// loaded.
final class WaitingForNotes extends TransferStep {
  const WaitingForNotes();
}

/// The new notes of a backup are being stored.
final class Importing extends TransferStep {
  const Importing();
}

/// [count] notes were saved to the file [fileName].
final class Exported extends TransferStep {
  const Exported({required this.fileName, required this.count});

  final String fileName;
  final int count;

  @override
  List<Object?> get props => [fileName, count];
}

/// The file [fileName] held [inFile] notes, of which [added] were new and
/// stored.
final class Imported extends TransferStep {
  const Imported({
    required this.fileName,
    required this.inFile,
    required this.added,
  });

  final String fileName;
  final int inFile;
  final int added;

  /// The notes of the file that were already stored (or repeated in it).
  int get skipped => inFile - added;

  @override
  List<Object?> get props => [fileName, inFile, added];
}

/// The user closed the file dialog without choosing a file.
final class TransferCancelled extends TransferStep {
  const TransferCancelled();
}

/// The transfer stopped for [reason]; no note was changed.
final class TransferFailed extends TransferStep {
  const TransferFailed(this.reason);

  final TransferFailure reason;

  @override
  List<Object?> get props => [reason];
}

enum TransferFailure {
  /// The older notes did not load, so not every note was there to export
  /// or to check an import against.
  notesNotLoaded,

  /// The picked file is not a notes backup.
  backupMalformed,

  /// The picked backup was written by a newer app.
  backupUnsupported,

  /// Writing the export file failed.
  fileNotWritten,

  /// Reading the picked file failed.
  fileNotRead,

  /// Storing the imported notes failed; none were stored.
  notesNotStored,
}
