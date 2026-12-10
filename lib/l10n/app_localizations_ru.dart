// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Поиск';

  @override
  String get overviewOptionsMenuLabel => 'Параметры';

  @override
  String get overviewDatePickerLabel => 'Фильтр по дате';

  @override
  String get search => 'Поиск';

  @override
  String get close => 'Закрыть';

  @override
  String get overviewNotificationNoteCopied =>
      'Текст заметки скопирован в буфер обмена';

  @override
  String get overviewNotificationDeleteText => 'Заметка была удалена';

  @override
  String get overviewNotificationDeleteUndoButton => 'Отменить';

  @override
  String get overviewGlobalInputHint => 'Введите вашу заметку...';

  @override
  String get overviewNotificationEmptyText => 'Поле ввода пустое';

  @override
  String get overviewNoNotesText => 'Нет заметок';

  @override
  String get overviewImportOptionText => 'Импорт';

  @override
  String get overviewExportOptionText => 'Экспорт';

  @override
  String get overviewTitleText => 'Заметки';

  @override
  String get overviewTitleFilteredText => 'Отфильтрованные заметки';

  @override
  String get overviewNotificationExported => 'Заметки экспортированы';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count заметок',
      few: 'Импортировано $count заметки',
      one: 'Импортирована $count заметка',
      zero: 'Нет новых заметок для импорта',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Этот файл не является резервной копией заметок';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Эта резервная копия создана более новой версией приложения';

  @override
  String get overviewNotificationActionFailed =>
      'Что-то пошло не так. Попробуйте ещё раз.';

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
  String get overviewNotificationNotAllLoaded =>
      'Не удалось загрузить все заметки, поэтому ничего не сделано. Попробуйте ещё раз.';
}
