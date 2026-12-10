// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Suche';

  @override
  String get overviewOptionsMenuLabel => 'Optionen';

  @override
  String get overviewDatePickerLabel => 'Nach Datum filtern';

  @override
  String get search => 'Suchen';

  @override
  String get close => 'Schließen';

  @override
  String get overviewNotificationNoteCopied =>
      'Notiztext in die Zwischenablage kopiert';

  @override
  String get overviewNotificationDeleteText => 'Notiz wurde gelöscht';

  @override
  String get overviewNotificationDeleteUndoButton => 'Rückgängig';

  @override
  String get overviewGlobalInputHint => 'Geben Sie Ihre Notiz ein...';

  @override
  String get overviewNotificationEmptyText => 'Textfeld ist leer';

  @override
  String get overviewNoNotesText => 'Keine Notizen';

  @override
  String get overviewImportOptionText => 'Importieren';

  @override
  String get overviewExportOptionText => 'Exportieren';

  @override
  String get overviewTitleText => 'Notizen';

  @override
  String get overviewTitleFilteredText => 'Gefilterte Notizen';

  @override
  String get overviewNotificationExported => 'Notizen exportiert';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen importiert',
      one: '1 Notiz importiert',
      zero: 'Keine neuen Notizen zum Importieren',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Diese Datei ist keine Notizen-Sicherung';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Diese Sicherung wurde mit einer neueren Version der App erstellt';

  @override
  String get overviewNotificationActionFailed =>
      'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get overviewLoadFailedText => 'Notizen konnten nicht geladen werden';

  @override
  String get overviewExportDialogTitle =>
      'Wählen Sie, wo die Sicherung gespeichert werden soll';

  @override
  String get overviewImportDialogTitle =>
      'Wählen Sie eine Notizen-Sicherung zum Importieren';

  @override
  String get overviewLoadingOlderText => 'Ältere Notizen werden geladen…';

  @override
  String get overviewOlderFailedText =>
      'Ältere Notizen konnten nicht geladen werden. Zum Wiederholen tippen.';

  @override
  String get overviewNotificationNotAllLoaded =>
      'Nicht alle Notizen konnten geladen werden, daher wurde nichts geändert. Bitte versuchen Sie es erneut.';
}
