// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Пошук';

  @override
  String get overviewOptionsMenuLabel => 'Параметри';

  @override
  String get overviewDatePickerLabel => 'Фільтр за датою';

  @override
  String get search => 'Пошук';

  @override
  String get close => 'Закрити';

  @override
  String get overviewNotificationNoteCopied =>
      'Текст нотатки скопійовано в буфер обміну';

  @override
  String get overviewNotificationDeleteText => 'Нотатку видалено';

  @override
  String get overviewNotificationDeleteUndoButton => 'Скасувати';

  @override
  String get overviewGlobalInputHint => 'Введіть вашу нотатку...';

  @override
  String get overviewNotificationEmptyText => 'Текстове поле порожнє';

  @override
  String get overviewNoNotesText => 'Немає нотаток';

  @override
  String get overviewImportOptionText => 'Імпортувати';

  @override
  String get overviewExportOptionText => 'Експортувати';

  @override
  String get overviewTitleText => 'Нотатки';

  @override
  String get overviewTitleFilteredText => 'Відфільтровані нотатки';

  @override
  String get overviewNotificationExported => 'Нотатки експортовано';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Імпортовано $count нотатки',
      many: 'Імпортовано $count нотаток',
      few: 'Імпортовано $count нотатки',
      one: 'Імпортовано $count нотатку',
      zero: 'Немає нових нотаток для імпорту',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Цей файл не є резервною копією нотаток';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Цю резервну копію створено новішою версією застосунку';

  @override
  String get overviewNotificationActionFailed =>
      'Щось пішло не так. Спробуйте ще раз.';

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
  String get overviewNotificationNotAllLoaded =>
      'Не вдалося завантажити всі нотатки, тому нічого не зроблено. Спробуйте ще раз.';
}
