// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get overviewInputSearchHint => '搜索';

  @override
  String get overviewOptionsMenuLabel => '选项';

  @override
  String get overviewDatePickerLabel => '按日期筛选';

  @override
  String get search => '搜索';

  @override
  String get close => '关闭';

  @override
  String get overviewNotificationNoteCopied => '笔记文本已复制到剪贴板';

  @override
  String get overviewNotificationDeleteText => '笔记已删除';

  @override
  String get overviewNotificationDeleteUndoButton => '撤销';

  @override
  String get overviewGlobalInputHint => '输入你的笔记...';

  @override
  String get overviewNotificationEmptyText => '文本字段为空';

  @override
  String get overviewNoNotesText => '没有笔记';

  @override
  String get overviewImportOptionText => '导入';

  @override
  String get overviewExportOptionText => '导出';

  @override
  String get overviewTitleText => '笔记';

  @override
  String get overviewTitleFilteredText => '筛选笔记';

  @override
  String get overviewNotificationExported => '笔记已导出';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已导入 $count 条笔记',
      zero: '没有可导入的新笔记',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed => '此文件不是笔记备份';

  @override
  String get overviewNotificationBackupUnsupported => '此备份由更新版本的应用创建';

  @override
  String get overviewNotificationActionFailed => '出了点问题，请重试。';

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
  String get overviewNotificationNotAllLoaded => '无法加载全部笔记，因此未执行任何操作。请重试。';
}
