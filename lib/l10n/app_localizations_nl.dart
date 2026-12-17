// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Notities doorzoeken…';

  @override
  String get overviewOptionsMenuLabel => 'Opties';

  @override
  String get overviewDatePickerLabel => 'Filteren op datum';

  @override
  String get search => 'Zoeken';

  @override
  String get close => 'Sluiten';

  @override
  String get overviewNotificationNoteCopied => 'Gekopieerd naar klembord';

  @override
  String get overviewNotificationDeleteText => 'Notitie verwijderd';

  @override
  String get overviewNotificationDeleteUndoButton => 'Ongedaan maken';

  @override
  String get overviewGlobalInputHint => 'Typ een notitie…';

  @override
  String get overviewNoNotesText => 'Geen notities';

  @override
  String get overviewImportOptionText => 'Importeren';

  @override
  String get overviewExportOptionText => 'Exporteren';

  @override
  String get transferFailedBackupMalformed =>
      'Dit bestand is geen notitieback-up';

  @override
  String get transferFailedBackupUnsupported =>
      'Deze back-up is gemaakt met een nieuwere versie van de app. Werk de app bij om hem te importeren.';

  @override
  String get overviewLoadFailedText => 'Kan notities niet laden';

  @override
  String get overviewExportDialogTitle =>
      'Kies waar de back-up moet worden opgeslagen';

  @override
  String get overviewImportDialogTitle =>
      'Kies een notitieback-up om te importeren';

  @override
  String get overviewLoadingOlderText => 'Oudere notities laden…';

  @override
  String get overviewOlderFailedText =>
      'Kan oudere notities niet laden. Tik om opnieuw te proberen.';

  @override
  String get transferFailedNotLoaded =>
      'Niet alle notities konden worden geladen, dus er is niets gedaan. Probeer het opnieuw.';

  @override
  String get overviewNoMatchesText => 'Geen overeenkomende notities';

  @override
  String get transferExportTitle => 'Notities exporteren';

  @override
  String get transferImportTitle => 'Notities importeren';

  @override
  String get transferExportWaitingHint =>
      'De export gaat verder zodra ze geladen zijn.';

  @override
  String get transferImportWaitingHint =>
      'De import gaat verder zodra ze geladen zijn.';

  @override
  String get transferImportingText => 'Notities importeren…';

  @override
  String get transferExportedText => 'Notities geëxporteerd';

  @override
  String get transferImportedText => 'Import voltooid';

  @override
  String get transferStatFile => 'Bestand';

  @override
  String get transferStatNotesSaved => 'Opgeslagen notities';

  @override
  String get transferStatNotesInFile => 'Notities in het bestand';

  @override
  String get transferStatNotesAdded => 'Nieuwe notities toegevoegd';

  @override
  String get transferStatNotesSkipped => 'Al aanwezig, overgeslagen';

  @override
  String get transferDoneButton => 'Klaar';

  @override
  String get overviewSettingsOptionText => 'Instellingen';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsAppearanceSection => 'Weergave';

  @override
  String get settingsThemeTitle => 'Thema';

  @override
  String get settingsThemeSystem => 'Systeemstandaard';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsThemeBlack => 'Zwart';

  @override
  String get settingsSaveFailedText => 'Kan de instelling niet opslaan';

  @override
  String get settingsLanguageTitle => 'Taal';

  @override
  String get settingsLanguageSystem => 'Systeemtaal';

  @override
  String get settingsNotesSection => 'Notities';

  @override
  String get settingsDateTitle => 'Datumnotatie';

  @override
  String get settingsDateIso => 'Jaar-maand-dag';

  @override
  String get settingsDateRegional => 'Regionaal';

  @override
  String get settingsDateRelative => 'Relatief';

  @override
  String get dateJustNow => 'zojuist';

  @override
  String dateMinutesAgo(int count) {
    return '$count min geleden';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count u geleden';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count d geleden';
  }

  @override
  String get settingsSwipeTitle => 'Veegacties';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Naar rechts vegen om te bewerken, naar links om te verwijderen';

  @override
  String get settingsSwipeEditTowardStart =>
      'Naar links vegen om te bewerken, naar rechts om te verwijderen';

  @override
  String get settingsConfirmDeleteTitle => 'Vragen voor verwijderen';

  @override
  String get deleteNoteQuestion => 'Deze notitie verwijderen?';

  @override
  String get deleteNoteButton => 'Verwijderen';

  @override
  String get settingsEnterSendsTitle => 'Enter-toets slaat de notitie op';

  @override
  String get settingsEnterSendsSubtitle => 'Uit: Enter begint een nieuwe regel';

  @override
  String get settingsTextSizeTitle => 'Tekstgrootte';

  @override
  String get settingsTextSizeSmall => 'Klein';

  @override
  String get settingsTextSizeNormal => 'Standaard';

  @override
  String get settingsTextSizeLarge => 'Groot';

  @override
  String get settingsTextSizeLargest => 'Zeer groot';

  @override
  String get settingsCompactListTitle => 'Compacte lijst';

  @override
  String get settingsCompactListSubtitle => 'Minder ruimte tussen notities';

  @override
  String get discardEditQuestion =>
      'Wijzigingen aan de notitie die je bewerkt negeren?';

  @override
  String get discardEditButton => 'Negeren';

  @override
  String get keepEditingButton => 'Verder bewerken';

  @override
  String overviewEditingLabel(String date) {
    return 'Notitie bewerken · $date';
  }

  @override
  String get overviewSendTooltip => 'Notitie opslaan';

  @override
  String get overviewCancelEditTooltip => 'Bewerken annuleren';

  @override
  String get overviewDateFilterClear => 'Datumfilter wissen';

  @override
  String get overviewNotificationSavedHidden =>
      'Opgeslagen, verborgen door het huidige filter';

  @override
  String get overviewNotificationShowButton => 'Tonen';

  @override
  String get noteActionEdit => 'Bewerken';

  @override
  String get overviewNotificationEditedText => 'Notitie bijgewerkt';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get failedSaveText =>
      'De notitie kon niet worden opgeslagen. Je tekst staat nog in het veld; probeer het opnieuw.';

  @override
  String get failedDeleteText =>
      'De notitie kon niet worden verwijderd. Ze staat weer in de lijst; probeer het opnieuw.';

  @override
  String get failedUndoText =>
      'Ongedaan maken mislukt. Tik op Opnieuw proberen.';

  @override
  String get failedCopyText =>
      'De notitie kon niet naar het klembord worden gekopieerd. Probeer het opnieuw.';

  @override
  String get failedFileWriteText =>
      'Het back-upbestand kon niet worden geschreven. Probeer het opnieuw of kies een andere plek.';

  @override
  String get failedFileReadText =>
      'Dat bestand kon niet worden gelezen. Probeer het opnieuw of kies een ander bestand.';

  @override
  String get failedImportStoreText =>
      'De geïmporteerde notities konden niet worden opgeslagen; er is niets veranderd. Probeer het opnieuw.';

  @override
  String get overviewAboutOptionText => 'Over';

  @override
  String get howItWorksTitle => 'Zo werkt het';

  @override
  String get howItWorksIntro => 'Zo werkt Octimemo:';

  @override
  String get howItWorksWrite =>
      'Schrijf in het veld onderaan en tik op de pijl om op te slaan. Enter begint een nieuwe regel.';

  @override
  String get howItWorksWriteEnterSends =>
      'Schrijf in het veld onderaan en druk op Enter of tik op de pijl om op te slaan.';

  @override
  String get howItWorksUndo =>
      'Ongedaan maken in het bericht dat volgt haalt een verwijderde notitie terug.';

  @override
  String get howItWorksLongPress =>
      'Houd een notitie ingedrukt om haar te bewerken, kopiëren of verwijderen.';

  @override
  String get howItWorksOptions =>
      'Opties in de balk onderaan: back-up, instellingen en deze uitleg.';

  @override
  String get howItWorksSearch => 'Doorzoek je notities.';

  @override
  String get howItWorksDate => 'Toon alleen de notities van één dag.';

  @override
  String get overviewClearFiltersButton => 'Filters wissen';
}
