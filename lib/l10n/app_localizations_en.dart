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
  String get overviewNotificationEmptyText => 'Write something first';

  @override
  String get overviewNoNotesText => 'No notes';

  @override
  String get overviewImportOptionText => 'Import';

  @override
  String get overviewExportOptionText => 'Export';

  @override
  String get overviewNotificationExported => 'Notes exported';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count notes',
      one: 'Imported 1 note',
      zero: 'No new notes to import',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'This file is not a notes backup';

  @override
  String get overviewNotificationBackupUnsupported =>
      'This backup was made by a newer version of the app';

  @override
  String get overviewNotificationActionFailed =>
      'Something went wrong. Please try again.';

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
  String get overviewNotificationNotAllLoaded =>
      'Couldn\'t load all notes, so nothing changed. Try again.';

  @override
  String get overviewNoMatchesText => 'No matching notes';
}
