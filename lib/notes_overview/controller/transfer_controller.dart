import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/controller/overview_controller.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';
import 'package:octimemo/notes_overview/models/models.dart';

/// Runs one export or import for the transfer page and tells it each
/// [TransferStep]. The notes stay the [OverviewController]'s: this waits
/// for them and hands an import's notes back to it.
///
/// Created and disposed by the transfer page. Leaving the page stops the
/// transfer before its next step; a step under way (a file dialog, storing
/// the notes) still finishes.
final class TransferController {
  TransferController({
    required OverviewController overview,
    required FilesIo files,
    required DateTime Function() now,
  })  : _overview = overview,
        _files = files,
        _now = now;

  final OverviewController _overview;
  final FilesIo _files;
  final DateTime Function() _now;

  static final _log = Logger('TransferController');

  final _step = ValueNotifier<TransferStep>(const ChoosingFile());

  ValueListenable<TransferStep> get step => _step;

  /// Ignored once disposed: an IO call can finish after the page is gone.
  void _show(TransferStep step) {
    if (!_disposed) _step.value = step;
  }

  var _disposed = false;

  /// Saves every note to a file the user chooses.
  Future<void> export({required String dialogTitle}) async {
    if (!_overview.state.value.hasEveryNote) {
      _show(const WaitingForNotes());
    }
    final notes = await _overview.everyNote();
    if (_disposed) return;
    if (notes == null) {
      _show(const TransferFailed(TransferFailure.notesNotLoaded));
      return;
    }
    _show(const ChoosingFile());
    final String? fileName;
    try {
      fileName = await _files.saveBytes(
        dialogTitle: dialogTitle,
        fileName: exportFileName(_now()),
        bytes: encodeNotesExport(notes),
      );
    } on Exception catch (error, stack) {
      _log.severe('Exporting notes failed', error, stack);
      _show(const TransferFailed(TransferFailure.fileNotWritten));
      return;
    }
    _show(
      fileName == null
          ? const TransferCancelled()
          : Exported(fileName: fileName, count: notes.length),
    );
  }

  /// Stores the new notes of a backup file the user picks. The user picks
  /// while the older notes load; storing waits for them.
  Future<void> import({required String dialogTitle}) async {
    _show(const ChoosingFile());
    final PickedText? file;
    try {
      file = await _files.pickText(
        dialogTitle: dialogTitle,
        extensions: ['json'],
      );
    } on Exception catch (error, stack) {
      _log.severe('Reading the backup failed', error, stack);
      _show(const TransferFailed(TransferFailure.fileNotRead));
      return;
    }
    if (file == null) {
      _show(const TransferCancelled());
      return;
    }

    final List<Note> incoming;
    switch (decodeNotesExport(file.text)) {
      case MalformedExport():
        _show(const TransferFailed(TransferFailure.backupMalformed));
        return;
      case UnsupportedExportVersion():
        _show(const TransferFailed(TransferFailure.backupUnsupported));
        return;
      case DecodedNotes(:final notes):
        incoming = notes;
    }

    if (!_overview.state.value.hasEveryNote) {
      _show(const WaitingForNotes());
    }
    final loaded = await _overview.everyNote();
    if (_disposed) return;
    if (loaded == null) {
      _show(const TransferFailed(TransferFailure.notesNotLoaded));
      return;
    }
    _show(const Importing());
    final added = await _overview.importNotes(incoming);
    _show(
      added == null
          ? const TransferFailed(TransferFailure.notesNotStored)
          : Imported(
              fileName: file.name,
              inFile: incoming.length,
              added: added,
            ),
    );
  }

  void dispose() {
    _disposed = true;
    _step.dispose();
  }
}
