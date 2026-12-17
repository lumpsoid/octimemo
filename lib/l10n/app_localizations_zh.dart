// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get overviewInputSearchHint => '搜索笔记…';

  @override
  String get overviewOptionsMenuLabel => '选项';

  @override
  String get overviewDatePickerLabel => '按日期筛选';

  @override
  String get search => '搜索';

  @override
  String get close => '关闭';

  @override
  String get overviewNotificationNoteCopied => '已复制到剪贴板';

  @override
  String get overviewNotificationDeleteText => '笔记已删除';

  @override
  String get overviewNotificationDeleteUndoButton => '撤销';

  @override
  String get overviewGlobalInputHint => '输入笔记…';

  @override
  String get overviewNoNotesText => '没有笔记';

  @override
  String get overviewImportOptionText => '导入';

  @override
  String get overviewExportOptionText => '导出';

  @override
  String get transferFailedBackupMalformed => '此文件不是笔记备份';

  @override
  String get transferFailedBackupUnsupported => '此备份由更新版本的应用创建。请更新应用后再导入。';

  @override
  String get overviewLoadFailedText => '无法加载笔记';

  @override
  String get overviewExportDialogTitle => '选择备份的保存位置';

  @override
  String get overviewImportDialogTitle => '选择要导入的笔记备份';

  @override
  String get overviewLoadingOlderText => '正在加载较早的笔记…';

  @override
  String get overviewOlderFailedText => '无法加载较早的笔记。点按以重试。';

  @override
  String get transferFailedNotLoaded => '无法加载全部笔记，因此未执行任何操作。请重试。';

  @override
  String get overviewNoMatchesText => '没有匹配的笔记';

  @override
  String get transferExportTitle => '导出笔记';

  @override
  String get transferImportTitle => '导入笔记';

  @override
  String get transferExportWaitingHint => '加载完成后将继续导出。';

  @override
  String get transferImportWaitingHint => '加载完成后将继续导入。';

  @override
  String get transferImportingText => '正在导入笔记…';

  @override
  String get transferExportedText => '笔记已导出';

  @override
  String get transferImportedText => '导入完成';

  @override
  String get transferStatFile => '文件';

  @override
  String get transferStatNotesSaved => '已保存的笔记';

  @override
  String get transferStatNotesInFile => '文件中的笔记';

  @override
  String get transferStatNotesAdded => '新增笔记';

  @override
  String get transferStatNotesSkipped => '已存在，已跳过';

  @override
  String get transferDoneButton => '完成';

  @override
  String get overviewSettingsOptionText => '设置';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsAppearanceSection => '外观';

  @override
  String get settingsThemeTitle => '主题';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsThemeBlack => '纯黑';

  @override
  String get settingsSaveFailedText => '无法保存设置';

  @override
  String get settingsLanguageTitle => '语言';

  @override
  String get settingsLanguageSystem => '跟随系统';

  @override
  String get settingsNotesSection => '笔记';

  @override
  String get settingsDateTitle => '日期格式';

  @override
  String get settingsDateIso => '年-月-日';

  @override
  String get settingsDateRegional => '地区格式';

  @override
  String get settingsDateRelative => '相对时间';

  @override
  String get dateJustNow => '刚刚';

  @override
  String dateMinutesAgo(int count) {
    return '$count分钟前';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count小时前';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count天前';
  }

  @override
  String get settingsSwipeTitle => '滑动操作';

  @override
  String get settingsSwipeEditTowardEnd => '右滑编辑，左滑删除';

  @override
  String get settingsSwipeEditTowardStart => '左滑编辑，右滑删除';

  @override
  String get settingsConfirmDeleteTitle => '删除前确认';

  @override
  String get deleteNoteQuestion => '删除这条笔记？';

  @override
  String get deleteNoteButton => '删除';

  @override
  String get settingsEnterSendsTitle => '按回车键保存笔记';

  @override
  String get settingsEnterSendsSubtitle => '关闭时，回车键换行';

  @override
  String get settingsTextSizeTitle => '文字大小';

  @override
  String get settingsTextSizeSmall => '小';

  @override
  String get settingsTextSizeNormal => '默认';

  @override
  String get settingsTextSizeLarge => '大';

  @override
  String get settingsTextSizeLargest => '特大';

  @override
  String get settingsCompactListTitle => '紧凑列表';

  @override
  String get settingsCompactListSubtitle => '减小笔记间距';

  @override
  String get discardEditQuestion => '放弃对正在编辑的笔记所做的更改？';

  @override
  String get discardEditButton => '放弃';

  @override
  String get keepEditingButton => '继续编辑';

  @override
  String overviewEditingLabel(String date) {
    return '正在编辑笔记 · $date';
  }

  @override
  String get overviewSendTooltip => '保存笔记';

  @override
  String get overviewCancelEditTooltip => '取消编辑';

  @override
  String get overviewDateFilterClear => '清除日期筛选';

  @override
  String get overviewNotificationSavedHidden => '已保存，但被当前筛选隐藏';

  @override
  String get overviewNotificationShowButton => '显示';

  @override
  String get noteActionEdit => '编辑';

  @override
  String get overviewNotificationEditedText => '笔记已更新';

  @override
  String get retry => '重试';

  @override
  String get failedSaveText => '无法保存笔记。文字仍在输入框中，请重试。';

  @override
  String get failedDeleteText => '无法删除笔记。笔记已回到列表中，请重试。';

  @override
  String get failedUndoText => '无法撤销。点按“重试”再试一次。';

  @override
  String get failedCopyText => '无法将笔记复制到剪贴板，请重试。';

  @override
  String get failedFileWriteText => '无法写入备份文件。请重试，或选择其他保存位置。';

  @override
  String get failedFileReadText => '无法读取该文件。请重试，或选择其他文件。';

  @override
  String get failedImportStoreText => '无法存储导入的笔记，因此没有任何更改。请重试。';

  @override
  String get overviewAboutOptionText => '关于';

  @override
  String get howItWorksTitle => '使用说明';

  @override
  String get howItWorksIntro => 'Octimemo 的使用方法：';

  @override
  String get howItWorksWrite => '在底部的输入框中书写，然后点按箭头保存。Enter 键换行。';

  @override
  String get howItWorksWriteEnterSends => '在底部的输入框中书写，然后按 Enter 键或点按箭头保存。';

  @override
  String get howItWorksUndo => '随后出现的消息中的“撤销”可恢复已删除的笔记。';

  @override
  String get howItWorksLongPress => '长按笔记可编辑、复制或删除。';

  @override
  String get howItWorksOptions => '下方栏中的选项：备份、设置和本说明。';

  @override
  String get howItWorksSearch => '搜索笔记。';

  @override
  String get howItWorksDate => '只显示某一天的笔记。';

  @override
  String get overviewClearFiltersButton => '清除筛选';
}
