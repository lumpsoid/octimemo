// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Пошук нотаток…';

  @override
  String get overviewOptionsMenuLabel => 'Параметри';

  @override
  String get overviewDatePickerLabel => 'Фільтр за датою';

  @override
  String get search => 'Пошук';

  @override
  String get close => 'Закрити';

  @override
  String get overviewNotificationNoteCopied => 'Скопійовано в буфер обміну';

  @override
  String get overviewNotificationDeleteText => 'Нотатку видалено';

  @override
  String get overviewNotificationDeleteUndoButton => 'Скасувати';

  @override
  String get overviewGlobalInputHint => 'Введіть нотатку…';

  @override
  String get overviewNoNotesText => 'Немає нотаток';

  @override
  String get overviewImportOptionText => 'Імпортувати';

  @override
  String get overviewExportOptionText => 'Експортувати';

  @override
  String get transferFailedBackupMalformed =>
      'Цей файл не є резервною копією нотаток';

  @override
  String get transferFailedBackupUnsupported =>
      'Цю резервну копію створено новішою версією застосунку. Оновіть застосунок, щоб імпортувати її.';

  @override
  String get overviewLoadFailedText => 'Не вдалося завантажити нотатки';

  @override
  String get overviewExportDialogTitle =>
      'Виберіть, куди зберегти резервну копію';

  @override
  String get overviewImportDialogTitle =>
      'Виберіть резервну копію нотаток для імпорту';

  @override
  String get overviewLoadingOlderText => 'Завантаження старіших нотаток…';

  @override
  String get overviewOlderFailedText =>
      'Не вдалося завантажити старіші нотатки. Торкніться, щоб повторити.';

  @override
  String get transferFailedNotLoaded =>
      'Не вдалося завантажити всі нотатки, тому нічого не зроблено. Спробуйте ще раз.';

  @override
  String get overviewNoMatchesText => 'Немає відповідних нотаток';

  @override
  String get transferExportTitle => 'Експорт нотаток';

  @override
  String get transferImportTitle => 'Імпорт нотаток';

  @override
  String get transferExportWaitingHint =>
      'Експорт продовжиться, коли вони завантажаться.';

  @override
  String get transferImportWaitingHint =>
      'Імпорт продовжиться, коли вони завантажаться.';

  @override
  String get transferImportingText => 'Імпорт нотаток…';

  @override
  String get transferExportedText => 'Нотатки експортовано';

  @override
  String get transferImportedText => 'Імпорт завершено';

  @override
  String get transferStatFile => 'Файл';

  @override
  String get transferStatNotesSaved => 'Збережено нотаток';

  @override
  String get transferStatNotesInFile => 'Нотаток у файлі';

  @override
  String get transferStatNotesAdded => 'Додано нових';

  @override
  String get transferStatNotesSkipped => 'Уже є, пропущено';

  @override
  String get transferDoneButton => 'Готово';

  @override
  String get overviewSettingsOptionText => 'Налаштування';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsAppearanceSection => 'Вигляд';

  @override
  String get settingsThemeTitle => 'Тема';

  @override
  String get settingsThemeSystem => 'Як у системі';

  @override
  String get settingsThemeLight => 'Світла';

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsThemeBlack => 'Чорна';

  @override
  String get settingsSaveFailedText => 'Не вдалося зберегти налаштування';

  @override
  String get settingsLanguageTitle => 'Мова';

  @override
  String get settingsLanguageSystem => 'Мова системи';

  @override
  String get settingsNotesSection => 'Нотатки';

  @override
  String get settingsDateTitle => 'Формат дати';

  @override
  String get settingsDateIso => 'Рік-місяць-день';

  @override
  String get settingsDateRegional => 'Регіональний';

  @override
  String get settingsDateRelative => 'Відносний';

  @override
  String get dateJustNow => 'щойно';

  @override
  String dateMinutesAgo(int count) {
    return '$count хв тому';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count год тому';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count дн тому';
  }

  @override
  String get settingsSwipeTitle => 'Дії при гортанні';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Праворуч — змінити, ліворуч — видалити';

  @override
  String get settingsSwipeEditTowardStart =>
      'Ліворуч — змінити, праворуч — видалити';

  @override
  String get settingsConfirmDeleteTitle => 'Питати перед видаленням';

  @override
  String get deleteNoteQuestion => 'Видалити цю нотатку?';

  @override
  String get deleteNoteButton => 'Видалити';

  @override
  String get settingsEnterSendsTitle => 'Enter зберігає нотатку';

  @override
  String get settingsEnterSendsSubtitle =>
      'Якщо вимкнено, Enter починає новий рядок';

  @override
  String get settingsTextSizeTitle => 'Розмір тексту';

  @override
  String get settingsTextSizeSmall => 'Дрібний';

  @override
  String get settingsTextSizeNormal => 'Звичайний';

  @override
  String get settingsTextSizeLarge => 'Великий';

  @override
  String get settingsTextSizeLargest => 'Найбільший';

  @override
  String get settingsCompactListTitle => 'Компактний список';

  @override
  String get settingsCompactListSubtitle => 'Менше місця між нотатками';

  @override
  String get discardEditQuestion =>
      'Не зберігати зміни в нотатці, що редагується?';

  @override
  String get discardEditButton => 'Не зберігати';

  @override
  String get keepEditingButton => 'Продовжити';

  @override
  String overviewEditingLabel(String date) {
    return 'Редагування нотатки · $date';
  }

  @override
  String get overviewSendTooltip => 'Зберегти нотатку';

  @override
  String get overviewCancelEditTooltip => 'Скасувати редагування';

  @override
  String get overviewDateFilterClear => 'Скинути фільтр за датою';

  @override
  String get overviewNotificationSavedHidden =>
      'Збережено, приховано поточним фільтром';

  @override
  String get overviewNotificationShowButton => 'Показати';

  @override
  String get noteActionEdit => 'Редагувати';

  @override
  String get overviewNotificationEditedText => 'Нотатку змінено';

  @override
  String get retry => 'Повторити';

  @override
  String get failedSaveText =>
      'Не вдалося зберегти нотатку. Текст залишився в полі; спробуйте ще раз.';

  @override
  String get failedDeleteText =>
      'Не вдалося видалити нотатку. Вона повернулася до списку; спробуйте ще раз.';

  @override
  String get failedUndoText => 'Не вдалося скасувати. Натисніть «Повторити».';

  @override
  String get failedCopyText =>
      'Не вдалося скопіювати нотатку в буфер обміну. Спробуйте ще раз.';

  @override
  String get failedFileWriteText =>
      'Не вдалося записати файл резервної копії. Спробуйте ще раз або виберіть інше місце.';

  @override
  String get failedFileReadText =>
      'Не вдалося прочитати файл. Спробуйте ще раз або виберіть інший файл.';

  @override
  String get failedImportStoreText =>
      'Не вдалося зберегти імпортовані нотатки, тож нічого не змінилося. Спробуйте ще раз.';

  @override
  String get overviewAboutOptionText => 'Про застосунок';

  @override
  String get howItWorksTitle => 'Як це працює';

  @override
  String get howItWorksIntro => 'Ось як працює Octimemo:';

  @override
  String get howItWorksWrite =>
      'Напишіть текст у полі внизу й натисніть стрілку, щоб зберегти. Enter починає новий рядок.';

  @override
  String get howItWorksWriteEnterSends =>
      'Напишіть текст у полі внизу й натисніть Enter або стрілку, щоб зберегти.';

  @override
  String get howItWorksUndo =>
      'Кнопка «Скасувати» в повідомленні, що з\'явиться, поверне видалену нотатку.';

  @override
  String get howItWorksLongPress =>
      'Натисніть і утримуйте нотатку, щоб змінити, скопіювати чи видалити її.';

  @override
  String get howItWorksOptions =>
      'Меню на панелі внизу: резервна копія, налаштування й ця довідка.';

  @override
  String get howItWorksSearch => 'Пошук у нотатках.';

  @override
  String get howItWorksDate => 'Показати нотатки лише за один день.';

  @override
  String get overviewClearFiltersButton => 'Скинути фільтри';
}
