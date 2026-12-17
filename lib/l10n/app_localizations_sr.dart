// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Претражи белешке…';

  @override
  String get overviewOptionsMenuLabel => 'Опције';

  @override
  String get overviewDatePickerLabel => 'Филтрирај по датуму';

  @override
  String get search => 'Претрага';

  @override
  String get close => 'Затвори';

  @override
  String get overviewNotificationNoteCopied => 'Копирано у привремену меморију';

  @override
  String get overviewNotificationDeleteText => 'Белешка је обрисана';

  @override
  String get overviewNotificationDeleteUndoButton => 'Поништи';

  @override
  String get overviewGlobalInputHint => 'Унесите белешку…';

  @override
  String get overviewNoNotesText => 'Нема белешки';

  @override
  String get overviewImportOptionText => 'Увези';

  @override
  String get overviewExportOptionText => 'Извези';

  @override
  String get transferFailedBackupMalformed =>
      'Ова датотека није резервна копија белешки';

  @override
  String get transferFailedBackupUnsupported =>
      'Ова резервна копија је направљена новијом верзијом апликације. Ажурирајте апликацију да бисте је увезли.';

  @override
  String get overviewLoadFailedText => 'Није могуће учитати белешке';

  @override
  String get overviewExportDialogTitle =>
      'Изаберите где да сачувате резервну копију';

  @override
  String get overviewImportDialogTitle =>
      'Изаберите резервну копију белешки за увоз';

  @override
  String get overviewLoadingOlderText => 'Учитавање старијих белешки…';

  @override
  String get overviewOlderFailedText =>
      'Није могуће учитати старије белешке. Додирните да покушате поново.';

  @override
  String get transferFailedNotLoaded =>
      'Није могуће учитати све белешке, па ништа није промењено. Покушајте поново.';

  @override
  String get overviewNoMatchesText => 'Нема одговарајућих белешки';

  @override
  String get transferExportTitle => 'Извоз белешки';

  @override
  String get transferImportTitle => 'Увоз белешки';

  @override
  String get transferExportWaitingHint =>
      'Извоз ће се наставити када се учитају.';

  @override
  String get transferImportWaitingHint =>
      'Увоз ће се наставити када се учитају.';

  @override
  String get transferImportingText => 'Увоз белешки…';

  @override
  String get transferExportedText => 'Белешке су извезене';

  @override
  String get transferImportedText => 'Увоз је завршен';

  @override
  String get transferStatFile => 'Датотека';

  @override
  String get transferStatNotesSaved => 'Сачувано белешки';

  @override
  String get transferStatNotesInFile => 'Белешки у датотеци';

  @override
  String get transferStatNotesAdded => 'Додато нових';

  @override
  String get transferStatNotesSkipped => 'Већ постоје, прескочено';

  @override
  String get transferDoneButton => 'Готово';

  @override
  String get overviewSettingsOptionText => 'Подешавања';

  @override
  String get settingsTitle => 'Подешавања';

  @override
  String get settingsAppearanceSection => 'Изглед';

  @override
  String get settingsThemeTitle => 'Тема';

  @override
  String get settingsThemeSystem => 'Као у систему';

  @override
  String get settingsThemeLight => 'Светла';

  @override
  String get settingsThemeDark => 'Тамна';

  @override
  String get settingsThemeBlack => 'Црна';

  @override
  String get settingsSaveFailedText => 'Подешавање није сачувано';

  @override
  String get settingsLanguageTitle => 'Језик';

  @override
  String get settingsLanguageSystem => 'Језик система';

  @override
  String get settingsNotesSection => 'Белешке';

  @override
  String get settingsDateTitle => 'Формат датума';

  @override
  String get settingsDateIso => 'Година-месец-дан';

  @override
  String get settingsDateRegional => 'Регионални';

  @override
  String get settingsDateRelative => 'Релативни';

  @override
  String get dateJustNow => 'управо';

  @override
  String dateMinutesAgo(int count) {
    return 'пре $count мин';
  }

  @override
  String dateHoursAgo(int count) {
    return 'пре $count ч';
  }

  @override
  String dateDaysAgo(int count) {
    return 'пре $count д';
  }

  @override
  String get settingsSwipeTitle => 'Радње превлачења';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Превуци удесно за измену, улево за брисање';

  @override
  String get settingsSwipeEditTowardStart =>
      'Превуци улево за измену, удесно за брисање';

  @override
  String get settingsConfirmDeleteTitle => 'Питај пре брисања';

  @override
  String get deleteNoteQuestion => 'Обрисати ову белешку?';

  @override
  String get deleteNoteButton => 'Обриши';

  @override
  String get settingsEnterSendsTitle => 'Тастер Enter чува белешку';

  @override
  String get settingsEnterSendsSubtitle =>
      'Када је искључено, Enter почиње нови ред';

  @override
  String get settingsTextSizeTitle => 'Величина текста';

  @override
  String get settingsTextSizeSmall => 'Мала';

  @override
  String get settingsTextSizeNormal => 'Подразумевана';

  @override
  String get settingsTextSizeLarge => 'Велика';

  @override
  String get settingsTextSizeLargest => 'Највећа';

  @override
  String get settingsCompactListTitle => 'Збијена листа';

  @override
  String get settingsCompactListSubtitle => 'Мање простора између белешки';

  @override
  String get discardEditQuestion => 'Одбацити измене белешке која се уређује?';

  @override
  String get discardEditButton => 'Одбаци';

  @override
  String get keepEditingButton => 'Настави уређивање';

  @override
  String overviewEditingLabel(String date) {
    return 'Уређивање белешке · $date';
  }

  @override
  String get overviewSendTooltip => 'Сачувај белешку';

  @override
  String get overviewCancelEditTooltip => 'Откажи уређивање';

  @override
  String get overviewDateFilterClear => 'Уклони филтер по датуму';

  @override
  String get overviewNotificationSavedHidden =>
      'Сачувано, скривено тренутним филтером';

  @override
  String get overviewNotificationShowButton => 'Прикажи';

  @override
  String get noteActionEdit => 'Уреди';

  @override
  String get overviewNotificationEditedText => 'Белешка је измењена';

  @override
  String get retry => 'Покушај поново';

  @override
  String get failedSaveText =>
      'Белешка није сачувана. Текст је и даље у пољу; покушајте поново.';

  @override
  String get failedDeleteText =>
      'Белешка није обрисана. Враћена је на листу; покушајте поново.';

  @override
  String get failedUndoText => 'Опозив није успео. Додирните Покушај поново.';

  @override
  String get failedCopyText =>
      'Белешка није копирана у оставу. Покушајте поново.';

  @override
  String get failedFileWriteText =>
      'Датотека резервне копије није уписана. Покушајте поново или изаберите друго место.';

  @override
  String get failedFileReadText =>
      'Датотека није прочитана. Покушајте поново или изаберите другу датотеку.';

  @override
  String get failedImportStoreText =>
      'Увезене белешке нису сачуване, па ништа није промењено. Покушајте поново.';

  @override
  String get overviewAboutOptionText => 'О апликацији';

  @override
  String get howItWorksTitle => 'Како функционише';

  @override
  String get howItWorksIntro => 'Ево како Octimemo функционише:';

  @override
  String get howItWorksWrite =>
      'Пишите у пољу на дну, па додирните стрелицу да сачувате. Enter почиње нови ред.';

  @override
  String get howItWorksWriteEnterSends =>
      'Пишите у пољу на дну, па притисните Enter или додирните стрелицу да сачувате.';

  @override
  String get howItWorksUndo =>
      'Опозови у поруци која следи враћа обрисану белешку.';

  @override
  String get howItWorksLongPress =>
      'Дуго притисните белешку да бисте је уредили, копирали или обрисали.';

  @override
  String get howItWorksOptions =>
      'Опције на траци испод: резервна копија, подешавања и ово упутство.';

  @override
  String get howItWorksSearch => 'Претражите белешке.';

  @override
  String get howItWorksDate => 'Прикажите само белешке једног дана.';

  @override
  String get overviewClearFiltersButton => 'Уклони филтере';
}
