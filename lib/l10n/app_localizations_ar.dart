// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get overviewInputSearchHint => 'ابحث في الملاحظات…';

  @override
  String get overviewOptionsMenuLabel => 'الخيارات';

  @override
  String get overviewDatePickerLabel => 'التصفية حسب التاريخ';

  @override
  String get search => 'بحث';

  @override
  String get close => 'إغلاق';

  @override
  String get overviewNotificationNoteCopied => 'تم النسخ إلى الحافظة';

  @override
  String get overviewNotificationDeleteText => 'تم حذف الملاحظة';

  @override
  String get overviewNotificationDeleteUndoButton => 'تراجع';

  @override
  String get overviewGlobalInputHint => 'اكتب ملاحظة…';

  @override
  String get overviewNotificationEmptyText => 'اكتب شيئًا أولاً';

  @override
  String get overviewNoNotesText => 'لا توجد ملاحظات';

  @override
  String get overviewImportOptionText => 'استيراد';

  @override
  String get overviewExportOptionText => 'تصدير';

  @override
  String get overviewNotificationExported => 'تم تصدير الملاحظات';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count ملاحظة',
      many: 'تم استيراد $count ملاحظة',
      few: 'تم استيراد $count ملاحظات',
      two: 'تم استيراد ملاحظتين',
      one: 'تم استيراد ملاحظة واحدة',
      zero: 'لا توجد ملاحظات جديدة للاستيراد',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'هذا الملف ليس نسخة احتياطية للملاحظات';

  @override
  String get overviewNotificationBackupUnsupported =>
      'تم إنشاء هذه النسخة الاحتياطية بإصدار أحدث من التطبيق';

  @override
  String get overviewNotificationActionFailed =>
      'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get overviewLoadFailedText => 'تعذر تحميل الملاحظات';

  @override
  String get overviewExportDialogTitle => 'اختر مكان حفظ النسخة الاحتياطية';

  @override
  String get overviewImportDialogTitle =>
      'اختر نسخة احتياطية للملاحظات لاستيرادها';

  @override
  String get overviewLoadingOlderText => 'جارٍ تحميل الملاحظات الأقدم…';

  @override
  String get overviewOlderFailedText =>
      'تعذر تحميل الملاحظات الأقدم. اضغط لإعادة المحاولة.';

  @override
  String get overviewNotificationNotAllLoaded =>
      'تعذر تحميل جميع الملاحظات، لذا لم يتم تنفيذ أي إجراء. يرجى المحاولة مرة أخرى.';

  @override
  String get overviewNoMatchesText => 'لا توجد ملاحظات مطابقة';
}
