// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Поиск заметок…';

  @override
  String get overviewOptionsMenuLabel => 'Параметры';

  @override
  String get overviewDatePickerLabel => 'Фильтр по дате';

  @override
  String get search => 'Поиск';

  @override
  String get close => 'Закрыть';

  @override
  String get overviewNotificationNoteCopied => 'Скопировано в буфер обмена';

  @override
  String get overviewNotificationDeleteText => 'Заметка удалена';

  @override
  String get overviewNotificationDeleteUndoButton => 'Отменить';

  @override
  String get overviewGlobalInputHint => 'Введите заметку…';

  @override
  String get overviewNoNotesText => 'Нет заметок';

  @override
  String get overviewImportOptionText => 'Импорт';

  @override
  String get overviewExportOptionText => 'Экспорт';

  @override
  String get transferFailedBackupMalformed =>
      'Этот файл не является резервной копией заметок';

  @override
  String get transferFailedBackupUnsupported =>
      'Эта резервная копия создана более новой версией приложения. Обновите приложение, чтобы импортировать её.';

  @override
  String get overviewLoadFailedText => 'Не удалось загрузить заметки';

  @override
  String get overviewExportDialogTitle =>
      'Выберите, куда сохранить резервную копию';

  @override
  String get overviewImportDialogTitle =>
      'Выберите резервную копию заметок для импорта';

  @override
  String get overviewLoadingOlderText => 'Загрузка старых заметок…';

  @override
  String get overviewOlderFailedText =>
      'Не удалось загрузить старые заметки. Нажмите, чтобы повторить.';

  @override
  String get transferFailedNotLoaded =>
      'Не удалось загрузить все заметки, поэтому ничего не сделано. Попробуйте ещё раз.';

  @override
  String get overviewNoMatchesText => 'Нет подходящих заметок';

  @override
  String get transferExportTitle => 'Экспорт заметок';

  @override
  String get transferImportTitle => 'Импорт заметок';

  @override
  String get transferExportWaitingHint =>
      'Экспорт продолжится, когда они загрузятся.';

  @override
  String get transferImportWaitingHint =>
      'Импорт продолжится, когда они загрузятся.';

  @override
  String get transferImportingText => 'Импорт заметок…';

  @override
  String get transferExportedText => 'Заметки экспортированы';

  @override
  String get transferImportedText => 'Импорт завершён';

  @override
  String get transferStatFile => 'Файл';

  @override
  String get transferStatNotesSaved => 'Сохранено заметок';

  @override
  String get transferStatNotesInFile => 'Заметок в файле';

  @override
  String get transferStatNotesAdded => 'Добавлено новых';

  @override
  String get transferStatNotesSkipped => 'Уже есть, пропущено';

  @override
  String get transferDoneButton => 'Готово';

  @override
  String get overviewSettingsOptionText => 'Настройки';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsAppearanceSection => 'Оформление';

  @override
  String get settingsThemeTitle => 'Тема';

  @override
  String get settingsThemeSystem => 'Как в системе';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsThemeBlack => 'Чёрная';

  @override
  String get settingsSaveFailedText => 'Не удалось сохранить настройку';

  @override
  String get settingsLanguageTitle => 'Язык';

  @override
  String get settingsLanguageSystem => 'Язык системы';

  @override
  String get settingsNotesSection => 'Заметки';

  @override
  String get settingsDateTitle => 'Формат даты';

  @override
  String get settingsDateIso => 'Год-месяц-день';

  @override
  String get settingsDateRegional => 'Региональный';

  @override
  String get settingsDateRelative => 'Относительный';

  @override
  String get dateJustNow => 'только что';

  @override
  String dateMinutesAgo(int count) {
    return '$count мин. назад';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count ч. назад';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count дн. назад';
  }

  @override
  String get settingsSwipeTitle => 'Действия при смахивании';

  @override
  String get settingsSwipeEditTowardEnd => 'Вправо — изменить, влево — удалить';

  @override
  String get settingsSwipeEditTowardStart =>
      'Влево — изменить, вправо — удалить';

  @override
  String get settingsConfirmDeleteTitle => 'Спрашивать перед удалением';

  @override
  String get deleteNoteQuestion => 'Удалить эту заметку?';

  @override
  String get deleteNoteButton => 'Удалить';

  @override
  String get settingsEnterSendsTitle => 'Enter сохраняет заметку';

  @override
  String get settingsEnterSendsSubtitle =>
      'Если выключено, Enter начинает новую строку';

  @override
  String get settingsTextSizeTitle => 'Размер текста';

  @override
  String get settingsTextSizeSmall => 'Мелкий';

  @override
  String get settingsTextSizeNormal => 'Обычный';

  @override
  String get settingsTextSizeLarge => 'Крупный';

  @override
  String get settingsTextSizeLargest => 'Самый крупный';

  @override
  String get settingsCompactListTitle => 'Компактный список';

  @override
  String get settingsCompactListSubtitle => 'Меньше места между заметками';

  @override
  String get discardEditQuestion =>
      'Не сохранять изменения в редактируемой заметке?';

  @override
  String get discardEditButton => 'Не сохранять';

  @override
  String get keepEditingButton => 'Продолжить';

  @override
  String overviewEditingLabel(String date) {
    return 'Редактирование заметки · $date';
  }

  @override
  String get overviewSendTooltip => 'Сохранить заметку';

  @override
  String get overviewCancelEditTooltip => 'Отменить редактирование';

  @override
  String get overviewDateFilterClear => 'Сбросить фильтр по дате';

  @override
  String get overviewNotificationSavedHidden =>
      'Сохранено, скрыто текущим фильтром';

  @override
  String get overviewNotificationShowButton => 'Показать';

  @override
  String get noteActionEdit => 'Редактировать';

  @override
  String get overviewNotificationEditedText => 'Заметка изменена';

  @override
  String get retry => 'Повторить';

  @override
  String get failedSaveText =>
      'Не удалось сохранить заметку. Текст остался в поле; попробуйте ещё раз.';

  @override
  String get failedDeleteText =>
      'Не удалось удалить заметку. Она вернулась в список; попробуйте ещё раз.';

  @override
  String get failedUndoText => 'Не удалось отменить. Нажмите «Повторить».';

  @override
  String get failedCopyText =>
      'Не удалось скопировать заметку в буфер обмена. Попробуйте ещё раз.';

  @override
  String get failedFileWriteText =>
      'Не удалось записать файл резервной копии. Попробуйте ещё раз или выберите другое место.';

  @override
  String get failedFileReadText =>
      'Не удалось прочитать файл. Попробуйте ещё раз или выберите другой файл.';

  @override
  String get failedImportStoreText =>
      'Не удалось сохранить импортированные заметки, ничего не изменилось. Попробуйте ещё раз.';

  @override
  String get overviewAboutOptionText => 'О приложении';

  @override
  String get howItWorksTitle => 'Как это работает';

  @override
  String get howItWorksIntro => 'Вот как работает Octimemo:';

  @override
  String get howItWorksWrite =>
      'Напишите текст в поле внизу и нажмите стрелку, чтобы сохранить. Enter начинает новую строку.';

  @override
  String get howItWorksWriteEnterSends =>
      'Напишите текст в поле внизу и нажмите Enter или стрелку, чтобы сохранить.';

  @override
  String get howItWorksUndo =>
      'Кнопка «Отменить» в появившемся сообщении вернёт удалённую заметку.';

  @override
  String get howItWorksLongPress =>
      'Нажмите на заметку и удерживайте, чтобы изменить, скопировать или удалить её.';

  @override
  String get howItWorksOptions =>
      'Меню на панели внизу: резервная копия, настройки и эта справка.';

  @override
  String get howItWorksSearch => 'Поиск по заметкам.';

  @override
  String get howItWorksDate => 'Показать заметки только за один день.';

  @override
  String get overviewClearFiltersButton => 'Сбросить фильтры';
}
