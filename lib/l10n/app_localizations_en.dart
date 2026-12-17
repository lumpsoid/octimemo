// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Search notes…';

  @override
  String get overviewOptionsMenuLabel => 'Options';

  @override
  String get overviewDatePickerLabel => 'Filter by date';

  @override
  String get search => 'Search';

  @override
  String get close => 'Close';

  @override
  String get overviewNotificationNoteCopied => 'Copied to clipboard';

  @override
  String get overviewNotificationDeleteText => 'Note deleted';

  @override
  String get overviewNotificationDeleteUndoButton => 'Undo';

  @override
  String get overviewGlobalInputHint => 'Write a note…';

  @override
  String get overviewNoNotesText => 'No notes';

  @override
  String get overviewImportOptionText => 'Import';

  @override
  String get overviewExportOptionText => 'Export';

  @override
  String get transferFailedBackupMalformed => 'This file is not a notes backup';

  @override
  String get transferFailedBackupUnsupported =>
      'This backup was made by a newer version of the app. Update the app to import it.';

  @override
  String get overviewLoadFailedText => 'Couldn\'t load notes';

  @override
  String get overviewExportDialogTitle => 'Choose where to save the backup';

  @override
  String get overviewImportDialogTitle => 'Choose a notes backup to import';

  @override
  String get overviewLoadingOlderText => 'Loading older notes…';

  @override
  String get overviewOlderFailedText =>
      'Couldn\'t load older notes. Tap to retry.';

  @override
  String get transferFailedNotLoaded =>
      'Couldn\'t load all notes, so nothing changed. Try again.';

  @override
  String get overviewNoMatchesText => 'No matching notes';

  @override
  String get transferExportTitle => 'Export notes';

  @override
  String get transferImportTitle => 'Import notes';

  @override
  String get transferExportWaitingHint =>
      'The export will continue once they are loaded.';

  @override
  String get transferImportWaitingHint =>
      'The import will continue once they are loaded.';

  @override
  String get transferImportingText => 'Importing notes…';

  @override
  String get transferExportedText => 'Notes exported';

  @override
  String get transferImportedText => 'Import finished';

  @override
  String get transferStatFile => 'File';

  @override
  String get transferStatNotesSaved => 'Notes saved';

  @override
  String get transferStatNotesInFile => 'Notes in the file';

  @override
  String get transferStatNotesAdded => 'New notes added';

  @override
  String get transferStatNotesSkipped => 'Already here, skipped';

  @override
  String get transferDoneButton => 'Done';

  @override
  String get overviewSettingsOptionText => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearanceSection => 'Appearance';

  @override
  String get settingsThemeTitle => 'Theme';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeBlack => 'Black';

  @override
  String get settingsSaveFailedText => 'Couldn\'t save the setting';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsNotesSection => 'Notes';

  @override
  String get settingsDateTitle => 'Date format';

  @override
  String get settingsDateIso => 'Year-month-day';

  @override
  String get settingsDateRegional => 'Regional';

  @override
  String get settingsDateRelative => 'Relative';

  @override
  String get dateJustNow => 'just now';

  @override
  String dateMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count d ago';
  }

  @override
  String get settingsSwipeTitle => 'Swipe actions';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Swipe right to edit, left to delete';

  @override
  String get settingsSwipeEditTowardStart =>
      'Swipe left to edit, right to delete';

  @override
  String get settingsConfirmDeleteTitle => 'Ask before deleting';

  @override
  String get deleteNoteQuestion => 'Delete this note?';

  @override
  String get deleteNoteButton => 'Delete';

  @override
  String get settingsEnterSendsTitle => 'Enter key saves the note';

  @override
  String get settingsEnterSendsSubtitle => 'When off, Enter starts a new line';

  @override
  String get settingsTextSizeTitle => 'Text size';

  @override
  String get settingsTextSizeSmall => 'Small';

  @override
  String get settingsTextSizeNormal => 'Default';

  @override
  String get settingsTextSizeLarge => 'Large';

  @override
  String get settingsTextSizeLargest => 'Largest';

  @override
  String get settingsCompactListTitle => 'Compact list';

  @override
  String get settingsCompactListSubtitle => 'Less space between notes';

  @override
  String get discardEditQuestion =>
      'Discard your changes to the note being edited?';

  @override
  String get discardEditButton => 'Discard';

  @override
  String get keepEditingButton => 'Keep editing';

  @override
  String overviewEditingLabel(String date) {
    return 'Editing note · $date';
  }

  @override
  String get overviewSendTooltip => 'Save note';

  @override
  String get overviewCancelEditTooltip => 'Cancel editing';

  @override
  String get overviewDateFilterClear => 'Clear date filter';

  @override
  String get overviewNotificationSavedHidden =>
      'Saved, hidden by the current filter';

  @override
  String get overviewNotificationShowButton => 'Show';

  @override
  String get noteActionEdit => 'Edit';

  @override
  String get overviewNotificationEditedText => 'Note updated';

  @override
  String get retry => 'Retry';

  @override
  String get failedSaveText =>
      'Couldn\'t save the note. Your text is still in the field; try again.';

  @override
  String get failedDeleteText =>
      'Couldn\'t delete the note. It\'s back in the list; try again.';

  @override
  String get failedUndoText => 'Couldn\'t undo. Tap Retry to try again.';

  @override
  String get failedCopyText =>
      'Couldn\'t copy the note to the clipboard. Try again.';

  @override
  String get failedFileWriteText =>
      'Couldn\'t write the backup file. Try again, or choose another place to save it.';

  @override
  String get failedFileReadText =>
      'Couldn\'t read that file. Try again, or choose another file.';

  @override
  String get failedImportStoreText =>
      'Couldn\'t store the imported notes, so nothing changed. Try again.';

  @override
  String get overviewAboutOptionText => 'About';

  @override
  String get howItWorksTitle => 'How it works';

  @override
  String get howItWorksIntro => 'Here\'s how Octimemo works:';

  @override
  String get howItWorksWrite =>
      'Write in the field at the bottom, then tap the arrow to save. Enter starts a new line.';

  @override
  String get howItWorksWriteEnterSends =>
      'Write in the field at the bottom, then press Enter or tap the arrow to save.';

  @override
  String get howItWorksUndo =>
      'Undo in the message that follows brings a deleted note back.';

  @override
  String get howItWorksLongPress =>
      'Long-press a note to edit, copy or delete it.';

  @override
  String get howItWorksOptions =>
      'Options in the bar below: backup, settings and this guide.';

  @override
  String get howItWorksSearch => 'Search your notes.';

  @override
  String get howItWorksDate => 'Show only the notes of one day.';

  @override
  String get overviewClearFiltersButton => 'Clear filters';
}
