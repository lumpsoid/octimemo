// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get overviewInputSearchHint => '検索';

  @override
  String get overviewOptionsMenuLabel => 'Options';

  @override
  String get overviewDatePickerLabel => 'Filter by date';

  @override
  String get search => 'Search';

  @override
  String get close => 'Close';

  @override
  String get overviewNotificationNoteCopied =>
      'Note text copied to the clipboard';

  @override
  String get overviewNotificationDeleteText => 'ノートが削除されました';

  @override
  String get overviewNotificationDeleteUndoButton => '元に戻す';

  @override
  String get overviewGlobalInputHint => 'ノートを入力...';

  @override
  String get overviewNotificationEmptyText => 'テキストフィールドが空です';

  @override
  String get overviewNoNotesText => 'ノートがありません';

  @override
  String get overviewImportOptionText => 'インポート';

  @override
  String get overviewExportOptionText => 'エクスポート';

  @override
  String get overviewTitleText => 'メモ';

  @override
  String get overviewTitleFilteredText => 'フィルタされたメモ';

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
  String get overviewLoadFailedText => 'Could not load notes';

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
      'Not all notes could be loaded, so nothing was done. Please try again.';
}
