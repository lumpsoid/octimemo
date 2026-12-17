// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Notizen durchsuchen…';

  @override
  String get overviewOptionsMenuLabel => 'Optionen';

  @override
  String get overviewDatePickerLabel => 'Nach Datum filtern';

  @override
  String get search => 'Suchen';

  @override
  String get close => 'Schließen';

  @override
  String get overviewNotificationNoteCopied => 'In die Zwischenablage kopiert';

  @override
  String get overviewNotificationDeleteText => 'Notiz gelöscht';

  @override
  String get overviewNotificationDeleteUndoButton => 'Rückgängig';

  @override
  String get overviewGlobalInputHint => 'Notiz schreiben…';

  @override
  String get overviewNoNotesText => 'Keine Notizen';

  @override
  String get overviewImportOptionText => 'Importieren';

  @override
  String get overviewExportOptionText => 'Exportieren';

  @override
  String get transferFailedBackupMalformed =>
      'Diese Datei ist keine Notizen-Sicherung';

  @override
  String get transferFailedBackupUnsupported =>
      'Diese Sicherung wurde mit einer neueren Version der App erstellt. Aktualisieren Sie die App, um sie zu importieren.';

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
  String get transferFailedNotLoaded =>
      'Nicht alle Notizen konnten geladen werden, daher wurde nichts geändert. Bitte versuchen Sie es erneut.';

  @override
  String get overviewNoMatchesText => 'Keine passenden Notizen';

  @override
  String get transferExportTitle => 'Notizen exportieren';

  @override
  String get transferImportTitle => 'Notizen importieren';

  @override
  String get transferExportWaitingHint =>
      'Der Export wird fortgesetzt, sobald sie geladen sind.';

  @override
  String get transferImportWaitingHint =>
      'Der Import wird fortgesetzt, sobald sie geladen sind.';

  @override
  String get transferImportingText => 'Notizen werden importiert…';

  @override
  String get transferExportedText => 'Notizen exportiert';

  @override
  String get transferImportedText => 'Import abgeschlossen';

  @override
  String get transferStatFile => 'Datei';

  @override
  String get transferStatNotesSaved => 'Gespeicherte Notizen';

  @override
  String get transferStatNotesInFile => 'Notizen in der Datei';

  @override
  String get transferStatNotesAdded => 'Neue Notizen hinzugefügt';

  @override
  String get transferStatNotesSkipped => 'Bereits vorhanden, übersprungen';

  @override
  String get transferDoneButton => 'Fertig';

  @override
  String get overviewSettingsOptionText => 'Einstellungen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsAppearanceSection => 'Darstellung';

  @override
  String get settingsThemeTitle => 'Design';

  @override
  String get settingsThemeSystem => 'Systemstandard';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsThemeBlack => 'Schwarz';

  @override
  String get settingsSaveFailedText =>
      'Die Einstellung konnte nicht gespeichert werden';

  @override
  String get settingsLanguageTitle => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Systemsprache';

  @override
  String get settingsNotesSection => 'Notizen';

  @override
  String get settingsDateTitle => 'Datumsformat';

  @override
  String get settingsDateIso => 'Jahr-Monat-Tag';

  @override
  String get settingsDateRegional => 'Regional';

  @override
  String get settingsDateRelative => 'Relativ';

  @override
  String get dateJustNow => 'gerade eben';

  @override
  String dateMinutesAgo(int count) {
    return 'vor $count Min.';
  }

  @override
  String dateHoursAgo(int count) {
    return 'vor $count Std.';
  }

  @override
  String dateDaysAgo(int count) {
    return 'vor $count T.';
  }

  @override
  String get settingsSwipeTitle => 'Wischgesten';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Nach rechts wischen zum Bearbeiten, nach links zum Löschen';

  @override
  String get settingsSwipeEditTowardStart =>
      'Nach links wischen zum Bearbeiten, nach rechts zum Löschen';

  @override
  String get settingsConfirmDeleteTitle => 'Vor dem Löschen fragen';

  @override
  String get deleteNoteQuestion => 'Diese Notiz löschen?';

  @override
  String get deleteNoteButton => 'Löschen';

  @override
  String get settingsEnterSendsTitle => 'Eingabetaste speichert die Notiz';

  @override
  String get settingsEnterSendsSubtitle =>
      'Wenn aus, beginnt die Eingabetaste eine neue Zeile';

  @override
  String get settingsTextSizeTitle => 'Textgröße';

  @override
  String get settingsTextSizeSmall => 'Klein';

  @override
  String get settingsTextSizeNormal => 'Standard';

  @override
  String get settingsTextSizeLarge => 'Groß';

  @override
  String get settingsTextSizeLargest => 'Sehr groß';

  @override
  String get settingsCompactListTitle => 'Kompakte Liste';

  @override
  String get settingsCompactListSubtitle => 'Weniger Abstand zwischen Notizen';

  @override
  String get discardEditQuestion =>
      'Änderungen an der bearbeiteten Notiz verwerfen?';

  @override
  String get discardEditButton => 'Verwerfen';

  @override
  String get keepEditingButton => 'Weiter bearbeiten';

  @override
  String overviewEditingLabel(String date) {
    return 'Notiz bearbeiten · $date';
  }

  @override
  String get overviewSendTooltip => 'Notiz speichern';

  @override
  String get overviewCancelEditTooltip => 'Bearbeitung abbrechen';

  @override
  String get overviewDateFilterClear => 'Datumsfilter entfernen';

  @override
  String get overviewNotificationSavedHidden =>
      'Gespeichert, vom aktuellen Filter ausgeblendet';

  @override
  String get overviewNotificationShowButton => 'Anzeigen';

  @override
  String get noteActionEdit => 'Bearbeiten';

  @override
  String get overviewNotificationEditedText => 'Notiz aktualisiert';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get failedSaveText =>
      'Die Notiz konnte nicht gespeichert werden. Ihr Text steht noch im Feld; versuchen Sie es erneut.';

  @override
  String get failedDeleteText =>
      'Die Notiz konnte nicht gelöscht werden. Sie ist wieder in der Liste; versuchen Sie es erneut.';

  @override
  String get failedUndoText =>
      'Rückgängig machen fehlgeschlagen. Tippen Sie auf „Erneut versuchen“.';

  @override
  String get failedCopyText =>
      'Die Notiz konnte nicht in die Zwischenablage kopiert werden. Versuchen Sie es erneut.';

  @override
  String get failedFileWriteText =>
      'Die Sicherungsdatei konnte nicht geschrieben werden. Versuchen Sie es erneut oder wählen Sie einen anderen Speicherort.';

  @override
  String get failedFileReadText =>
      'Die Datei konnte nicht gelesen werden. Versuchen Sie es erneut oder wählen Sie eine andere Datei.';

  @override
  String get failedImportStoreText =>
      'Die importierten Notizen konnten nicht gespeichert werden; nichts wurde geändert. Versuchen Sie es erneut.';

  @override
  String get overviewAboutOptionText => 'Über';

  @override
  String get howItWorksTitle => 'So funktioniert\'s';

  @override
  String get howItWorksIntro => 'So funktioniert Octimemo:';

  @override
  String get howItWorksWrite =>
      'Schreiben Sie in das Feld unten und tippen Sie zum Speichern auf den Pfeil. Die Eingabetaste beginnt eine neue Zeile.';

  @override
  String get howItWorksWriteEnterSends =>
      'Schreiben Sie in das Feld unten und drücken Sie zum Speichern die Eingabetaste oder tippen Sie auf den Pfeil.';

  @override
  String get howItWorksUndo =>
      '„Rückgängig“ in der folgenden Meldung holt eine gelöschte Notiz zurück.';

  @override
  String get howItWorksLongPress =>
      'Halten Sie eine Notiz gedrückt, um sie zu bearbeiten, zu kopieren oder zu löschen.';

  @override
  String get howItWorksOptions =>
      'Optionen in der Leiste unten: Sicherung, Einstellungen und diese Anleitung.';

  @override
  String get howItWorksSearch => 'Notizen durchsuchen.';

  @override
  String get howItWorksDate => 'Nur die Notizen eines Tages anzeigen.';

  @override
  String get overviewClearFiltersButton => 'Filter entfernen';
}
