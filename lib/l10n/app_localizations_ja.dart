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
  String get overviewNoNotesText => 'メモがありません';

  @override
  String get overviewImportOptionText => 'インポート';

  @override
  String get overviewExportOptionText => 'エクスポート';

  @override
  String get transferFailedBackupMalformed => 'このファイルはメモのバックアップではありません';

  @override
  String get transferFailedBackupUnsupported =>
      'このバックアップは新しいバージョンのアプリで作成されています。インポートするにはアプリを更新してください。';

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
  String get transferFailedNotLoaded =>
      '一部のメモを読み込めなかったため、何も実行されませんでした。もう一度お試しください。';

  @override
  String get overviewNoMatchesText => '一致するメモはありません';

  @override
  String get transferExportTitle => 'メモをエクスポート';

  @override
  String get transferImportTitle => 'メモをインポート';

  @override
  String get transferExportWaitingHint => '読み込みが終わるとエクスポートを続けます。';

  @override
  String get transferImportWaitingHint => '読み込みが終わるとインポートを続けます。';

  @override
  String get transferImportingText => 'メモをインポートしています…';

  @override
  String get transferExportedText => 'メモをエクスポートしました';

  @override
  String get transferImportedText => 'インポートが完了しました';

  @override
  String get transferStatFile => 'ファイル';

  @override
  String get transferStatNotesSaved => '保存したメモ';

  @override
  String get transferStatNotesInFile => 'ファイル内のメモ';

  @override
  String get transferStatNotesAdded => '追加した新しいメモ';

  @override
  String get transferStatNotesSkipped => '既にあるためスキップ';

  @override
  String get transferDoneButton => '完了';

  @override
  String get overviewSettingsOptionText => '設定';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsAppearanceSection => '表示';

  @override
  String get settingsThemeTitle => 'テーマ';

  @override
  String get settingsThemeSystem => 'システムに従う';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsThemeBlack => 'ブラック';

  @override
  String get settingsSaveFailedText => '設定を保存できませんでした';

  @override
  String get settingsLanguageTitle => '言語';

  @override
  String get settingsLanguageSystem => 'システムの言語';

  @override
  String get settingsNotesSection => 'メモ';

  @override
  String get settingsDateTitle => '日付の形式';

  @override
  String get settingsDateIso => '年-月-日';

  @override
  String get settingsDateRegional => '地域の形式';

  @override
  String get settingsDateRelative => '相対';

  @override
  String get dateJustNow => 'たった今';

  @override
  String dateMinutesAgo(int count) {
    return '$count分前';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count日前';
  }

  @override
  String get settingsSwipeTitle => 'スワイプ操作';

  @override
  String get settingsSwipeEditTowardEnd => '右にスワイプで編集、左で削除';

  @override
  String get settingsSwipeEditTowardStart => '左にスワイプで編集、右で削除';

  @override
  String get settingsConfirmDeleteTitle => '削除前に確認する';

  @override
  String get deleteNoteQuestion => 'このメモを削除しますか？';

  @override
  String get deleteNoteButton => '削除';

  @override
  String get settingsEnterSendsTitle => 'Enter キーでメモを保存';

  @override
  String get settingsEnterSendsSubtitle => 'オフのときは Enter で改行します';

  @override
  String get settingsTextSizeTitle => '文字サイズ';

  @override
  String get settingsTextSizeSmall => '小';

  @override
  String get settingsTextSizeNormal => '標準';

  @override
  String get settingsTextSizeLarge => '大';

  @override
  String get settingsTextSizeLargest => '特大';

  @override
  String get settingsCompactListTitle => 'コンパクト表示';

  @override
  String get settingsCompactListSubtitle => 'メモの間隔を狭くします';

  @override
  String get discardEditQuestion => '編集中のメモの変更を破棄しますか？';

  @override
  String get discardEditButton => '破棄';

  @override
  String get keepEditingButton => '編集を続ける';

  @override
  String overviewEditingLabel(String date) {
    return 'メモを編集中 · $date';
  }

  @override
  String get overviewSendTooltip => 'メモを保存';

  @override
  String get overviewCancelEditTooltip => '編集をキャンセル';

  @override
  String get overviewDateFilterClear => '日付フィルタを解除';

  @override
  String get overviewNotificationSavedHidden => '保存しました（現在のフィルタで非表示）';

  @override
  String get overviewNotificationShowButton => '表示';

  @override
  String get noteActionEdit => '編集';

  @override
  String get overviewNotificationEditedText => 'メモを更新しました';

  @override
  String get retry => '再試行';

  @override
  String get failedSaveText => 'メモを保存できませんでした。テキストは入力欄に残っています。もう一度お試しください。';

  @override
  String get failedDeleteText => 'メモを削除できませんでした。メモは一覧に戻っています。もう一度お試しください。';

  @override
  String get failedUndoText => '元に戻せませんでした。「再試行」をタップしてください。';

  @override
  String get failedCopyText => 'メモをクリップボードにコピーできませんでした。もう一度お試しください。';

  @override
  String get failedFileWriteText =>
      'バックアップファイルを書き込めませんでした。もう一度試すか、別の保存先を選んでください。';

  @override
  String get failedFileReadText => 'ファイルを読み込めませんでした。もう一度試すか、別のファイルを選んでください。';

  @override
  String get failedImportStoreText =>
      'インポートしたメモを保存できなかったため、何も変更されていません。もう一度お試しください。';

  @override
  String get overviewAboutOptionText => 'このアプリについて';

  @override
  String get howItWorksTitle => '使い方';

  @override
  String get howItWorksIntro => 'Octimemo の使い方：';

  @override
  String get howItWorksWrite => '下の欄に入力し、矢印をタップして保存します。Enter キーで改行します。';

  @override
  String get howItWorksWriteEnterSends => '下の欄に入力し、Enter キーを押すか矢印をタップして保存します。';

  @override
  String get howItWorksUndo => '続いて表示されるメッセージの「元に戻す」で、削除したメモを戻せます。';

  @override
  String get howItWorksLongPress => 'メモを長押しすると、編集・コピー・削除ができます。';

  @override
  String get howItWorksOptions => '下のバーのオプション：バックアップ、設定、このガイド。';

  @override
  String get howItWorksSearch => 'メモを検索します。';

  @override
  String get howItWorksDate => '1 日分のメモだけを表示します。';

  @override
  String get overviewClearFiltersButton => 'フィルタを解除';
}
