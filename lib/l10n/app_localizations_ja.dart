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
  String get overviewOptionsMenuLabel => 'オプション';

  @override
  String get overviewDatePickerLabel => '日付で絞り込む';

  @override
  String get search => '検索';

  @override
  String get close => '閉じる';

  @override
  String get overviewNotificationNoteCopied => 'ノートのテキストをクリップボードにコピーしました';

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
  String get overviewNotificationExported => 'ノートをエクスポートしました';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のノートをインポートしました',
      zero: 'インポートする新しいノートはありません',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed => 'このファイルはノートのバックアップではありません';

  @override
  String get overviewNotificationBackupUnsupported =>
      'このバックアップは新しいバージョンのアプリで作成されています';

  @override
  String get overviewNotificationActionFailed => '問題が発生しました。もう一度お試しください。';

  @override
  String get overviewLoadFailedText => 'ノートを読み込めませんでした';

  @override
  String get overviewExportDialogTitle => 'バックアップの保存先を選択してください';

  @override
  String get overviewImportDialogTitle => 'インポートするノートのバックアップを選択してください';

  @override
  String get overviewLoadingOlderText => '古いノートを読み込んでいます…';

  @override
  String get overviewOlderFailedText => '古いノートを読み込めませんでした。タップして再試行してください。';

  @override
  String get overviewNotificationNotAllLoaded =>
      '一部のノートを読み込めなかったため、何も実行されませんでした。もう一度お試しください。';
}
