// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get overviewInputSearchHint => 'メモを検索…';

  @override
  String get overviewOptionsMenuLabel => 'オプション';

  @override
  String get overviewDatePickerLabel => '日付で絞り込む';

  @override
  String get search => '検索';

  @override
  String get close => '閉じる';

  @override
  String get overviewNotificationNoteCopied => 'クリップボードにコピーしました';

  @override
  String get overviewNotificationDeleteText => 'メモを削除しました';

  @override
  String get overviewNotificationDeleteUndoButton => '元に戻す';

  @override
  String get overviewGlobalInputHint => 'メモを入力…';

  @override
  String get overviewNotificationEmptyText => 'メモを入力してください';

  @override
  String get overviewNoNotesText => 'メモがありません';

  @override
  String get overviewImportOptionText => 'インポート';

  @override
  String get overviewExportOptionText => 'エクスポート';

  @override
  String get overviewNotificationExported => 'メモをエクスポートしました';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のメモをインポートしました',
      zero: 'インポートする新しいメモはありません',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed => 'このファイルはメモのバックアップではありません';

  @override
  String get overviewNotificationBackupUnsupported =>
      'このバックアップは新しいバージョンのアプリで作成されています';

  @override
  String get overviewNotificationActionFailed => '問題が発生しました。もう一度お試しください。';

  @override
  String get overviewLoadFailedText => 'メモを読み込めませんでした';

  @override
  String get overviewExportDialogTitle => 'バックアップの保存先を選択してください';

  @override
  String get overviewImportDialogTitle => 'インポートするメモのバックアップを選択してください';

  @override
  String get overviewLoadingOlderText => '古いメモを読み込んでいます…';

  @override
  String get overviewOlderFailedText => '古いメモを読み込めませんでした。タップして再試行してください。';

  @override
  String get overviewNotificationNotAllLoaded =>
      '一部のメモを読み込めなかったため、何も実行されませんでした。もう一度お試しください。';

  @override
  String get overviewNoMatchesText => '一致するメモはありません';
}
