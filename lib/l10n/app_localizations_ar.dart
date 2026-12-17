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
  String get overviewNoNotesText => 'لا توجد ملاحظات';

  @override
  String get overviewImportOptionText => 'استيراد';

  @override
  String get overviewExportOptionText => 'تصدير';

  @override
  String get transferFailedBackupMalformed =>
      'هذا الملف ليس نسخة احتياطية للملاحظات';

  @override
  String get transferFailedBackupUnsupported =>
      'تم إنشاء هذه النسخة الاحتياطية بإصدار أحدث من التطبيق. حدّث التطبيق لاستيرادها.';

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
  String get transferFailedNotLoaded =>
      'تعذر تحميل جميع الملاحظات، لذا لم يتم تنفيذ أي إجراء. يرجى المحاولة مرة أخرى.';

  @override
  String get overviewNoMatchesText => 'لا توجد ملاحظات مطابقة';

  @override
  String get transferExportTitle => 'تصدير الملاحظات';

  @override
  String get transferImportTitle => 'استيراد الملاحظات';

  @override
  String get transferExportWaitingHint => 'سيستمر التصدير بعد اكتمال تحميلها.';

  @override
  String get transferImportWaitingHint =>
      'سيستمر الاستيراد بعد اكتمال تحميلها.';

  @override
  String get transferImportingText => 'جارٍ استيراد الملاحظات…';

  @override
  String get transferExportedText => 'تم تصدير الملاحظات';

  @override
  String get transferImportedText => 'اكتمل الاستيراد';

  @override
  String get transferStatFile => 'الملف';

  @override
  String get transferStatNotesSaved => 'الملاحظات المحفوظة';

  @override
  String get transferStatNotesInFile => 'الملاحظات في الملف';

  @override
  String get transferStatNotesAdded => 'الملاحظات الجديدة المضافة';

  @override
  String get transferStatNotesSkipped => 'موجودة مسبقًا، تم تخطيها';

  @override
  String get transferDoneButton => 'تم';

  @override
  String get overviewSettingsOptionText => 'الإعدادات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsAppearanceSection => 'المظهر';

  @override
  String get settingsThemeTitle => 'السمة';

  @override
  String get settingsThemeSystem => 'إعداد النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeBlack => 'أسود';

  @override
  String get settingsSaveFailedText => 'تعذّر حفظ الإعداد';

  @override
  String get settingsLanguageTitle => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get settingsNotesSection => 'الملاحظات';

  @override
  String get settingsDateTitle => 'تنسيق التاريخ';

  @override
  String get settingsDateIso => 'سنة-شهر-يوم';

  @override
  String get settingsDateRegional => 'إقليمي';

  @override
  String get settingsDateRelative => 'نسبي';

  @override
  String get dateJustNow => 'الآن';

  @override
  String dateMinutesAgo(int count) {
    return 'منذ $count د';
  }

  @override
  String dateHoursAgo(int count) {
    return 'منذ $count س';
  }

  @override
  String dateDaysAgo(int count) {
    return 'منذ $count ي';
  }

  @override
  String get settingsSwipeTitle => 'إجراءات السحب';

  @override
  String get settingsSwipeEditTowardEnd => 'اسحب لليسار للتعديل ولليمين للحذف';

  @override
  String get settingsSwipeEditTowardStart =>
      'اسحب لليمين للتعديل ولليسار للحذف';

  @override
  String get settingsConfirmDeleteTitle => 'السؤال قبل الحذف';

  @override
  String get deleteNoteQuestion => 'هل تريد حذف هذه الملاحظة؟';

  @override
  String get deleteNoteButton => 'حذف';

  @override
  String get settingsEnterSendsTitle => 'مفتاح الإدخال يحفظ الملاحظة';

  @override
  String get settingsEnterSendsSubtitle =>
      'عند الإيقاف، يبدأ مفتاح الإدخال سطرًا جديدًا';

  @override
  String get settingsTextSizeTitle => 'حجم النص';

  @override
  String get settingsTextSizeSmall => 'صغير';

  @override
  String get settingsTextSizeNormal => 'افتراضي';

  @override
  String get settingsTextSizeLarge => 'كبير';

  @override
  String get settingsTextSizeLargest => 'الأكبر';

  @override
  String get settingsCompactListTitle => 'قائمة مضغوطة';

  @override
  String get settingsCompactListSubtitle => 'مسافة أقل بين الملاحظات';

  @override
  String get discardEditQuestion => 'تجاهل تغييراتك على الملاحظة قيد التحرير؟';

  @override
  String get discardEditButton => 'تجاهل';

  @override
  String get keepEditingButton => 'متابعة التحرير';

  @override
  String overviewEditingLabel(String date) {
    return 'تحرير ملاحظة · $date';
  }

  @override
  String get overviewSendTooltip => 'حفظ الملاحظة';

  @override
  String get overviewCancelEditTooltip => 'إلغاء التحرير';

  @override
  String get overviewDateFilterClear => 'إزالة تصفية التاريخ';

  @override
  String get overviewNotificationSavedHidden =>
      'تم الحفظ، لكن التصفية الحالية تخفيها';

  @override
  String get overviewNotificationShowButton => 'إظهار';

  @override
  String get noteActionEdit => 'تحرير';

  @override
  String get overviewNotificationEditedText => 'تم تحديث الملاحظة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get failedSaveText =>
      'تعذّر حفظ الملاحظة. لا يزال نصك في الحقل؛ حاول مرة أخرى.';

  @override
  String get failedDeleteText =>
      'تعذّر حذف الملاحظة. عادت إلى القائمة؛ حاول مرة أخرى.';

  @override
  String get failedUndoText =>
      'تعذّر التراجع. اضغط إعادة المحاولة للمحاولة مرة أخرى.';

  @override
  String get failedCopyText => 'تعذّر نسخ الملاحظة إلى الحافظة. حاول مرة أخرى.';

  @override
  String get failedFileWriteText =>
      'تعذّرت كتابة ملف النسخة الاحتياطية. حاول مرة أخرى أو اختر مكانًا آخر لحفظه.';

  @override
  String get failedFileReadText =>
      'تعذّرت قراءة هذا الملف. حاول مرة أخرى أو اختر ملفًا آخر.';

  @override
  String get failedImportStoreText =>
      'تعذّر تخزين الملاحظات المستوردة، لذلك لم يتغير شيء. حاول مرة أخرى.';

  @override
  String get overviewAboutOptionText => 'حول التطبيق';

  @override
  String get howItWorksTitle => 'طريقة الاستخدام';

  @override
  String get howItWorksIntro => 'إليك طريقة عمل Octimemo:';

  @override
  String get howItWorksWrite =>
      'اكتب في الحقل بالأسفل، ثم اضغط على السهم للحفظ. مفتاح الإدخال يبدأ سطرًا جديدًا.';

  @override
  String get howItWorksWriteEnterSends =>
      'اكتب في الحقل بالأسفل، ثم اضغط مفتاح الإدخال أو السهم للحفظ.';

  @override
  String get howItWorksUndo =>
      'زر التراجع في الرسالة التالية يعيد الملاحظة المحذوفة.';

  @override
  String get howItWorksLongPress =>
      'اضغط مطولًا على ملاحظة لتحريرها أو نسخها أو حذفها.';

  @override
  String get howItWorksOptions =>
      'الخيارات في الشريط بالأسفل: النسخ الاحتياطي والإعدادات وهذا الدليل.';

  @override
  String get howItWorksSearch => 'ابحث في ملاحظاتك.';

  @override
  String get howItWorksDate => 'اعرض ملاحظات يوم واحد فقط.';

  @override
  String get overviewClearFiltersButton => 'مسح عوامل التصفية';
}
