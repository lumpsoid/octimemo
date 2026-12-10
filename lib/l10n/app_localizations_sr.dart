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
  String get overviewNotificationEmptyText => 'Прво унесите текст';

  @override
  String get overviewNoNotesText => 'Нема белешки';

  @override
  String get overviewImportOptionText => 'Увези';

  @override
  String get overviewExportOptionText => 'Извези';

  @override
  String get overviewNotificationExported => 'Белешке су извезене';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Увезено је $count белешки',
      few: 'Увезене су $count белешке',
      one: 'Увезена је $count белешка',
      zero: 'Нема нових белешки за увоз',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Ова датотека није резервна копија белешки';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Ова резервна копија је направљена новијом верзијом апликације';

  @override
  String get overviewNotificationActionFailed =>
      'Дошло је до грешке. Покушајте поново.';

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
  String get overviewNotificationNotAllLoaded =>
      'Није могуће учитати све белешке, па ништа није промењено. Покушајте поново.';

  @override
  String get overviewNoMatchesText => 'Нема одговарајућих белешки';
}
