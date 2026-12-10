import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/controller/overview_outcome.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';
import 'package:octimemo/notes_overview/models/models.dart';

/// Runs the overview screen: sequences IO calls and [OverviewState]
/// transitions. It only sequences; every decision about notes is made by
/// [OverviewState] or the codec.
///
/// State changes after the IO succeeds; a failed IO call leaves state as it
/// was and returns [ActionFailed]. The one exception is delete, which removes
/// the note at once (a dismissed list item must leave the list) and puts it
/// back if the store fails.
///
/// Created and disposed by the page that shows it.
final class OverviewController {
  OverviewController({
    required NotesStore notes,
    required CopyText copyText,
    required FilesIo files,
    required DateTime Function() now,
  })  : _notes = notes,
        _copyText = copyText,
        _files = files,
        _now = now;

  final NotesStore _notes;
  final CopyText _copyText;
  final FilesIo _files;
  final DateTime Function() _now;

  static final _log = Logger('OverviewController');

  final _state = ValueNotifier(const OverviewState());

  ValueListenable<OverviewState> get state => _state;

  OverviewState get _current => _state.value;

  /// Ignored once disposed: an IO call can finish after the page is gone.
  set _current(OverviewState state) {
    if (!_disposed) _state.value = state;
  }

  var _disposed = false;

  /// How many of the newest notes load first: a few screens' worth, so
  /// the screen fills at once and the rest load behind them.
  static const newestPageSize = 200;

  /// The running or last load of the older notes.
  Future<void> _olderLoad = Future.value();

  /// Loads the newest notes, shows them, then loads the older ones.
  Future<void> load() async {
    final List<Note> newest;
    try {
      newest = await _notes.loadNewest(newestPageSize);
    } on Exception catch (error, stack) {
      _log.severe('Loading notes failed', error, stack);
      _current = _current.loadFailed();
      return;
    }
    _current = _current.loadedNewest(newest, pageSize: newestPageSize);
    await (_olderLoad = _loadOlder());
  }

  /// Loads the older notes again if they failed; otherwise waits for the
  /// load already under way, if any.
  Future<void> retryOlder() {
    if (_current.load is OlderFailed) {
      _current = _current.retryingOlder();
      _olderLoad = _loadOlder();
    }
    return _olderLoad;
  }

  Future<void> _loadOlder() async {
    if (_current.load case LoadingOlder(:final olderThan)) {
      final List<Note> older;
      try {
        older = await _notes.loadOlderThan(olderThan);
      } on Exception catch (error, stack) {
        _log.severe('Loading older notes failed', error, stack);
        _current = _current.olderLoadFailed();
        return;
      }
      // Read the state after the await: the user may have searched, saved
      // or edited while the older notes loaded.
      _current = _current.loadedOlder(older);
    }
  }

  /// Waits until every note is loaded, trying the older notes once more if
  /// they failed; false when they still did not load.
  Future<bool> _everyNoteLoaded() async {
    await retryOlder();
    return _current.load is AllLoaded;
  }

  // Input

  void changeInput(String text) => _current = _current.withInputText(text);

  void startEdit(Note note) => _current = _current.editing(note);

  void cancelEdit() => _current = _current.withInputCleared();

  Future<OverviewOutcome> submit() async {
    switch (_current.submission(_now())) {
      case NothingToSubmit():
        return const InputEmpty();
      case UnchangedNote():
        _current = _current.withInputCleared();
        return const Done();
      case SaveNote(:final note):
        if (!await _attempt('Saving a note', () => _notes.save(note))) {
          return const ActionFailed();
        }
        _current = _current.withSaved(note).withInputCleared();
        return const Done();
    }
  }

  // Notes

  Future<OverviewOutcome> delete(int id) async {
    final note = _current.noteById(id);
    if (note == null) return const Done();
    _current = _current.withRemoved(note);
    if (!await _attempt('Deleting a note', () => _notes.delete(id))) {
      _current = _current.withRestored(note);
      return const ActionFailed();
    }
    return const NoteDeleted();
  }

  Future<OverviewOutcome> undoDelete() async {
    final note = _current.restoration(_now());
    if (note == null) return const Done();
    if (!await _attempt('Restoring a note', () => _notes.save(note))) {
      return const ActionFailed();
    }
    _current = _current.withRestored(note);
    return const Done();
  }

  Future<OverviewOutcome> copy(Note note) async {
    if (!await _attempt('Copying a note', () => _copyText(note.body))) {
      return const ActionFailed();
    }
    return const NoteCopied();
  }

  // Backup

  Future<OverviewOutcome> export({required String dialogTitle}) async {
    if (!await _everyNoteLoaded()) return const NotesNotLoaded();
    try {
      final saved = await _files.saveBytes(
        dialogTitle: dialogTitle,
        fileName: exportFileName(_now()),
        bytes: encodeNotesExport(_current.notes),
      );
      return saved ? const NotesExported() : const Done();
    } on Exception catch (error, stack) {
      _log.severe('Exporting notes failed', error, stack);
      return const ActionFailed();
    }
  }

  Future<OverviewOutcome> import({required String dialogTitle}) async {
    final String? content;
    try {
      content = await _files.pickText(
        dialogTitle: dialogTitle,
        extensions: ['json'],
      );
    } on Exception catch (error, stack) {
      _log.severe('Reading the backup failed', error, stack);
      return const ActionFailed();
    }
    if (content == null) return const Done();
    // Checked after the picker: the user picks while the notes load.
    if (!await _everyNoteLoaded()) return const NotesNotLoaded();

    switch (decodeNotesExport(content)) {
      case MalformedExport():
        return const BackupMalformed();
      case UnsupportedExportVersion():
        return const BackupUnsupported();
      case DecodedNotes(:final notes):
        final fresh = notesNotIn(notes, _current.notes);
        if (!await _attempt('Importing notes', () => _notes.insertAll(fresh))) {
          return const ActionFailed();
        }
        _current = _current.withSavedAll(fresh);
        return NotesImported(fresh.length);
    }
  }

  // Filters and search

  void changeQuery(String query) => _current = _current.withQuery(query);

  void selectDate(DateTime date) => _current = _current.withDate(date);

  void clearDate() => _current = _current.withoutDate();

  void openSearch() => _current = _current.withSearchOpen();

  void closeSearch() => _current = _current.withSearchClosed();

  /// A back gesture the screen kept (see [OverviewState.canPop]).
  void back() => _current = _current.back();

  void dispose() {
    _disposed = true;
    _state.dispose();
  }

  /// Runs [io]; logs and returns `false` if it throws.
  Future<bool> _attempt(String what, Future<void> Function() io) async {
    try {
      await io();
      return true;
    } on Exception catch (error, stack) {
      _log.severe('$what failed', error, stack);
      return false;
    }
  }
}
