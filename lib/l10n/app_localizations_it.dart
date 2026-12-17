// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Cerca nelle note…';

  @override
  String get overviewOptionsMenuLabel => 'Opzioni';

  @override
  String get overviewDatePickerLabel => 'Filtra per data';

  @override
  String get search => 'Cerca';

  @override
  String get close => 'Chiudi';

  @override
  String get overviewNotificationNoteCopied => 'Copiato negli appunti';

  @override
  String get overviewNotificationDeleteText => 'Nota eliminata';

  @override
  String get overviewNotificationDeleteUndoButton => 'Annulla';

  @override
  String get overviewGlobalInputHint => 'Scrivi una nota…';

  @override
  String get overviewNoNotesText => 'Nessuna nota';

  @override
  String get overviewImportOptionText => 'Importa';

  @override
  String get overviewExportOptionText => 'Esporta';

  @override
  String get transferFailedBackupMalformed =>
      'Questo file non è un backup di note';

  @override
  String get transferFailedBackupUnsupported =>
      'Questo backup è stato creato con una versione più recente dell\'app. Aggiorna l\'app per importarlo.';

  @override
  String get overviewLoadFailedText => 'Impossibile caricare le note';

  @override
  String get overviewExportDialogTitle => 'Scegli dove salvare il backup';

  @override
  String get overviewImportDialogTitle =>
      'Scegli un backup di note da importare';

  @override
  String get overviewLoadingOlderText => 'Caricamento delle note meno recenti…';

  @override
  String get overviewOlderFailedText =>
      'Impossibile caricare le note meno recenti. Tocca per riprovare.';

  @override
  String get transferFailedNotLoaded =>
      'Non è stato possibile caricare tutte le note, quindi non è stato fatto nulla. Riprova.';

  @override
  String get overviewNoMatchesText => 'Nessuna nota corrispondente';

  @override
  String get transferExportTitle => 'Esporta note';

  @override
  String get transferImportTitle => 'Importa note';

  @override
  String get transferExportWaitingHint =>
      'L’esportazione continuerà quando saranno caricate.';

  @override
  String get transferImportWaitingHint =>
      'L’importazione continuerà quando saranno caricate.';

  @override
  String get transferImportingText => 'Importazione delle note…';

  @override
  String get transferExportedText => 'Note esportate';

  @override
  String get transferImportedText => 'Importazione completata';

  @override
  String get transferStatFile => 'File';

  @override
  String get transferStatNotesSaved => 'Note salvate';

  @override
  String get transferStatNotesInFile => 'Note nel file';

  @override
  String get transferStatNotesAdded => 'Nuove note aggiunte';

  @override
  String get transferStatNotesSkipped => 'Già presenti, saltate';

  @override
  String get transferDoneButton => 'Fatto';

  @override
  String get overviewSettingsOptionText => 'Impostazioni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsAppearanceSection => 'Aspetto';

  @override
  String get settingsThemeTitle => 'Tema';

  @override
  String get settingsThemeSystem => 'Predefinito di sistema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsThemeBlack => 'Nero';

  @override
  String get settingsSaveFailedText => 'Impossibile salvare l\'impostazione';

  @override
  String get settingsLanguageTitle => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Lingua di sistema';

  @override
  String get settingsNotesSection => 'Note';

  @override
  String get settingsDateTitle => 'Formato data';

  @override
  String get settingsDateIso => 'Anno-mese-giorno';

  @override
  String get settingsDateRegional => 'Regionale';

  @override
  String get settingsDateRelative => 'Relativo';

  @override
  String get dateJustNow => 'proprio ora';

  @override
  String dateMinutesAgo(int count) {
    return '$count min fa';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count h fa';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count g fa';
  }

  @override
  String get settingsSwipeTitle => 'Azioni di scorrimento';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Scorri a destra per modificare, a sinistra per eliminare';

  @override
  String get settingsSwipeEditTowardStart =>
      'Scorri a sinistra per modificare, a destra per eliminare';

  @override
  String get settingsConfirmDeleteTitle => 'Chiedi prima di eliminare';

  @override
  String get deleteNoteQuestion => 'Eliminare questa nota?';

  @override
  String get deleteNoteButton => 'Elimina';

  @override
  String get settingsEnterSendsTitle => 'Il tasto Invio salva la nota';

  @override
  String get settingsEnterSendsSubtitle => 'Se disattivato, Invio va a capo';

  @override
  String get settingsTextSizeTitle => 'Dimensione del testo';

  @override
  String get settingsTextSizeSmall => 'Piccola';

  @override
  String get settingsTextSizeNormal => 'Predefinita';

  @override
  String get settingsTextSizeLarge => 'Grande';

  @override
  String get settingsTextSizeLargest => 'Molto grande';

  @override
  String get settingsCompactListTitle => 'Elenco compatto';

  @override
  String get settingsCompactListSubtitle => 'Meno spazio tra le note';

  @override
  String get discardEditQuestion =>
      'Scartare le modifiche alla nota in modifica?';

  @override
  String get discardEditButton => 'Scarta';

  @override
  String get keepEditingButton => 'Continua a modificare';

  @override
  String overviewEditingLabel(String date) {
    return 'Modifica nota · $date';
  }

  @override
  String get overviewSendTooltip => 'Salva nota';

  @override
  String get overviewCancelEditTooltip => 'Annulla modifica';

  @override
  String get overviewDateFilterClear => 'Rimuovi filtro data';

  @override
  String get overviewNotificationSavedHidden =>
      'Salvata, nascosta dal filtro attuale';

  @override
  String get overviewNotificationShowButton => 'Mostra';

  @override
  String get noteActionEdit => 'Modifica';

  @override
  String get overviewNotificationEditedText => 'Nota aggiornata';

  @override
  String get retry => 'Riprova';

  @override
  String get failedSaveText =>
      'Impossibile salvare la nota. Il testo è ancora nel campo; riprova.';

  @override
  String get failedDeleteText =>
      'Impossibile eliminare la nota. È tornata nell\'elenco; riprova.';

  @override
  String get failedUndoText =>
      'Impossibile annullare. Tocca Riprova per tentare di nuovo.';

  @override
  String get failedCopyText =>
      'Impossibile copiare la nota negli appunti. Riprova.';

  @override
  String get failedFileWriteText =>
      'Impossibile scrivere il file di backup. Riprova o scegli un\'altra posizione.';

  @override
  String get failedFileReadText =>
      'Impossibile leggere il file. Riprova o scegli un altro file.';

  @override
  String get failedImportStoreText =>
      'Impossibile salvare le note importate, quindi non è cambiato nulla. Riprova.';

  @override
  String get overviewAboutOptionText => 'Informazioni';

  @override
  String get howItWorksTitle => 'Come funziona';

  @override
  String get howItWorksIntro => 'Ecco come funziona Octimemo:';

  @override
  String get howItWorksWrite =>
      'Scrivi nel campo in basso, poi tocca la freccia per salvare. Invio va a capo.';

  @override
  String get howItWorksWriteEnterSends =>
      'Scrivi nel campo in basso, poi premi Invio o tocca la freccia per salvare.';

  @override
  String get howItWorksUndo =>
      'Annulla, nel messaggio che segue, ripristina una nota eliminata.';

  @override
  String get howItWorksLongPress =>
      'Tieni premuta una nota per modificarla, copiarla o eliminarla.';

  @override
  String get howItWorksOptions =>
      'Opzioni nella barra in basso: backup, impostazioni e questa guida.';

  @override
  String get howItWorksSearch => 'Cerca nelle tue note.';

  @override
  String get howItWorksDate => 'Mostra solo le note di un giorno.';

  @override
  String get overviewClearFiltersButton => 'Rimuovi filtri';
}
