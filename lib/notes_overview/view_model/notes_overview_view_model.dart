// ignore_for_file: use_setters_to_change_properties

import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/foundation.dart';
import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/service_locator/service_locator.dart';

sealed class NotesOverviewEffect extends Equatable {
  const NotesOverviewEffect();

  @override
  List<Object> get props => [];
}

class ClearGlobalInputEffect extends NotesOverviewEffect {
  const ClearGlobalInputEffect();
}

class NoteDeletedEffect extends NotesOverviewEffect {
  const NoteDeletedEffect();
}

class OpenMenuEffect extends NotesOverviewEffect {
  const OpenMenuEffect();
}

class FocusGlobalInputEffect extends NotesOverviewEffect {
  const FocusGlobalInputEffect();
}

class UnFocusGlobalInputEffect extends NotesOverviewEffect {
  const UnFocusGlobalInputEffect();
}

/// When user tries to add empty note
class EmptyGlobalInputEffect extends NotesOverviewEffect {
  const EmptyGlobalInputEffect();
}

class FillGlobalInputEffect extends NotesOverviewEffect {
  const FillGlobalInputEffect(this.text);
  final String text;

  @override
  List<Object> get props => [text];
}

class CopiedToClipboardEvent extends NotesOverviewEffect {
  const CopiedToClipboardEvent(this.message);
  final String message;

  @override
  List<Object> get props => [message];
}

class ShowMessageEvent extends NotesOverviewEffect {
  const ShowMessageEvent(this.message);
  final String message;

  @override
  List<Object> get props => [message];
}

class ErrorEvent extends NotesOverviewEffect {
  const ErrorEvent(this.error);
  final String error;

  @override
  List<Object> get props => [error];
}

class EditingState {
  const EditingState({
    required this.text,
    this.noteId,
  });

  const EditingState.empty()
      : noteId = null,
        text = '';
  final int? noteId;
  final String text;

  bool get isEditing => noteId != null;
  bool get isEmpty => noteId == null && text.isEmpty;

  EditingState clear() {
    return const EditingState.empty();
  }

  EditingState copyWith({
    String? text,
    int? noteId,
  }) {
    return EditingState(
      text: text ?? this.text,
      noteId: noteId ?? this.noteId,
    );
  }
}

enum NotesOverviewStatus { loading, loaded, error }

class NotesOverviewViewModel {
  NotesOverviewViewModel({
    NotesStore? store,
    CopyText copyText = copyToSystemClipboard,
    FilesIo files = const PickerFiles(),
  })  : _store = store ?? getIt<NotesStore>(),
        _copyText = copyText,
        _files = files,
        _effect = StreamController<NotesOverviewEffect?>.broadcast();

  final NotesStore _store;
  final CopyText _copyText;
  final FilesIo _files;

  // State ValueNotifiers
  Note? _lastDeletedNote; // Not a ValueNotifier, just internal state

  // Core states
  final canPop = ValueNotifier<bool>(true);
  final status =
      ValueNotifier<NotesOverviewStatus>(NotesOverviewStatus.loading);
  final notes = ValueNotifier<IList<Note>>(const IList<Note>.empty());
  final editingState = ValueNotifier<EditingState>(const EditingState.empty());
  final selectedDate = ValueNotifier<DateTime?>(null);
  final searchQuery = ValueNotifier<String>('');
  final filters = FilterManager(const IMap.empty());

  final isActiveSearch = ValueNotifier(false);

  // Event notifier for side effects
  late final StreamController<NotesOverviewEffect?> _effect;

  Stream<NotesOverviewEffect?> get effect => _effect.stream;

  Future<void> init() async {
    await _loadNotes();
  }

  Future<void> _loadNotes() async {
    status.value = NotesOverviewStatus.loading;
    try {
      await _reloadNotes();
      status.value = NotesOverviewStatus.loaded;
    } catch (e) {
      status.value = NotesOverviewStatus.error;
      _effect.add(ErrorEvent(e.toString()));
    }
  }

  // Interim until fcis-06: re-read the store after each write instead of
  // patching state, since the store no longer pushes changes.
  Future<void> _reloadNotes() async {
    notes.value = (await _store.loadAll()).lock;
  }

  Future<void> addEffect(NotesOverviewEffect e) async {
    _effect.add(e);
  }

  Future<void> clearEffect() async {
    _effect.add(null);
  }

  Future<void> changeQuery(String query) async {
    filters.setFilter(QueryFilter(query));
    canPop.value = false;
  }

  Future<void> clearQuery() async {
    filters.removeFilter(QueryFilter);
    maybeCanPop();
  }

  // UI Actions
  Future<void> copyToClipboard(String text) async {
    await _copyText(text);
    _effect.add(const CopiedToClipboardEvent('Copied to clipboard'));
  }

  void changeInput(String text) {
    editingState.value = editingState.value.copyWith(text: text);
  }

  Note getNoteReversed(int index) {
    final reversedIndex = notes.value.length - 1 - index;
    return notes.value.get(reversedIndex);
  }

  Future<void> addNote() async {
    final note = Note.create(
      body: editingState.value.text,
      now: DateTime.now(),
    );
    await _store.save(note);
    await _reloadNotes();
    await clearInput();
  }

  Future<void> clearInput() async {
    editingState.value = editingState.value.clear();
    await addEffect(const ClearGlobalInputEffect());
  }

  Future<void> deleteNote(int id) async {
    if (id == editingState.value.noteId) {
      await clearInput();
    }

    final noteToDelete = notes.value.firstWhere((el) => el.id == id);
    _lastDeletedNote = noteToDelete;
    unawaited(addEffect(const NoteDeletedEffect()));

    await _store.delete(id);
    await _reloadNotes();
  }

  Future<void> restoreNote() async {
    if (_lastDeletedNote != null) {
      await _store.save(_lastDeletedNote!.rotateId(DateTime.now()));
      await _reloadNotes();
    }
  }

  Future<void> updateNote() async {
    final bodyNew = editingState.value.text;
    final note = notes.value.firstWhere(
      (note) => note.id == editingState.value.noteId,
    );

    if (note.body != bodyNew) {
      await _store.save(note.copyWith(body: bodyNew));
      await _reloadNotes();
    }

    await clearInput();
  }

  void editNote(Note note) {
    editingState.value = editingState.value.copyWith(
      text: note.body,
      noteId: note.id,
    );
  }

  Future<void> startEditing(int noteId, String text) async {
    editingState.value = editingState.value.copyWith(
      noteId: noteId,
      text: text,
    );
    await addEffect(FillGlobalInputEffect(text));
    await addEffect(const FocusGlobalInputEffect());
  }

  void processNote() {
    final isEdition = editingState.value.noteId != null;

    if (editingState.value.text.isEmpty) {
      addEffect(const EmptyGlobalInputEffect());
      return;
    }

    if (isEdition) {
      updateNote();
      return;
    }

    addNote();
  }

  void cancelEdit() {
    editingState.value = editingState.value.clear();
  }

  void selectDate(DateTime pickedDate) {
    filters.setFilter(DateFilter(pickedDate));
    canPop.value = false;
  }

  void clearDate() {
    filters.removeFilter(DateFilter);
    maybeCanPop();
  }

  IList<Note> getFilteredNotes() {
    return filters.applyFilters(notes.value);
  }

  Future<void> exportNotes() async {
    final now = DateTime.now();
    final timeStamp = '${now.year}-${now.month}-${now.day}';
    final fileName = 'notes_export_$timeStamp.json';

    await _files.saveBytes(
      dialogTitle: 'Select a folder to export csv with notes',
      fileName: fileName,
      bytes: encodeNotesExport(notes.value),
    );
    _effect.add(const ShowMessageEvent('Notes were exported'));
  }

  Future<void> importNotes() async {
    try {
      final content = await _files.pickText(
        dialogTitle: 'Select the notes backup to import',
        extensions: ['json'],
      );
      if (content == null) return;

      switch (decodeNotesExport(content)) {
        case DecodedNotes(:final notes):
          await _store.insertAll(notesNotIn(notes, this.notes.value));
          await _reloadNotes();
          _effect.add(const ShowMessageEvent('Notes were imported'));
        case MalformedExport():
          _effect.add(const ErrorEvent('Not a notes backup file'));
        case UnsupportedExportVersion(:final version):
          _effect.add(ErrorEvent('Unsupported backup version: $version'));
      }
    } catch (e) {
      _effect.add(ErrorEvent(e.toString()));
    }
  }

  void maybeCanPop() {
    if (filters.value.isNotEmpty) {
      canPop.value = false;
    }

    canPop.value = true;
  }

  // ignore: avoid_positional_boolean_parameters
  void onPop(bool didPop, Object? result) {
    if (filters.value.isNotEmpty) {
      filters.clearFilters();
      canPop.value = true;
    }

    if (isActiveSearch.value) {
      toggleSearch();
    }
  }

  void toggleSearch() {
    // if search is active
    // we can't pop on back gesture
    canPop.value = isActiveSearch.value;

    isActiveSearch.value = !isActiveSearch.value;
  }

  void openMenu() {
    _effect.add(const OpenMenuEffect());
  }

  // Cleanup
  void dispose() {
    status.dispose();
    notes.dispose();
    editingState.dispose();
    searchQuery.dispose();
    selectedDate.dispose();
    isActiveSearch.dispose();
    _effect.close();
  }
}
