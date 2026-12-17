// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Rechercher dans les notes…';

  @override
  String get overviewOptionsMenuLabel => 'Options';

  @override
  String get overviewDatePickerLabel => 'Filtrer par date';

  @override
  String get search => 'Rechercher';

  @override
  String get close => 'Fermer';

  @override
  String get overviewNotificationNoteCopied => 'Copié dans le presse-papiers';

  @override
  String get overviewNotificationDeleteText => 'Note supprimée';

  @override
  String get overviewNotificationDeleteUndoButton => 'Annuler';

  @override
  String get overviewGlobalInputHint => 'Saisissez une note…';

  @override
  String get overviewNoNotesText => 'Aucune note';

  @override
  String get overviewImportOptionText => 'Importer';

  @override
  String get overviewExportOptionText => 'Exporter';

  @override
  String get transferFailedBackupMalformed =>
      'Ce fichier n\'est pas une sauvegarde de notes';

  @override
  String get transferFailedBackupUnsupported =>
      'Cette sauvegarde a été créée par une version plus récente de l\'application. Mettez l\'application à jour pour l\'importer.';

  @override
  String get overviewLoadFailedText => 'Impossible de charger les notes';

  @override
  String get overviewExportDialogTitle =>
      'Choisissez où enregistrer la sauvegarde';

  @override
  String get overviewImportDialogTitle =>
      'Choisissez une sauvegarde de notes à importer';

  @override
  String get overviewLoadingOlderText => 'Chargement des notes plus anciennes…';

  @override
  String get overviewOlderFailedText =>
      'Impossible de charger les notes plus anciennes. Appuyez pour réessayer.';

  @override
  String get transferFailedNotLoaded =>
      'Toutes les notes n\'ont pas pu être chargées, aucune action n\'a donc été effectuée. Veuillez réessayer.';

  @override
  String get overviewNoMatchesText => 'Aucune note correspondante';

  @override
  String get transferExportTitle => 'Exporter les notes';

  @override
  String get transferImportTitle => 'Importer des notes';

  @override
  String get transferExportWaitingHint =>
      'L’export reprendra une fois qu’elles seront chargées.';

  @override
  String get transferImportWaitingHint =>
      'L’import reprendra une fois qu’elles seront chargées.';

  @override
  String get transferImportingText => 'Import des notes…';

  @override
  String get transferExportedText => 'Notes exportées';

  @override
  String get transferImportedText => 'Import terminé';

  @override
  String get transferStatFile => 'Fichier';

  @override
  String get transferStatNotesSaved => 'Notes enregistrées';

  @override
  String get transferStatNotesInFile => 'Notes dans le fichier';

  @override
  String get transferStatNotesAdded => 'Nouvelles notes ajoutées';

  @override
  String get transferStatNotesSkipped => 'Déjà présentes, ignorées';

  @override
  String get transferDoneButton => 'Terminé';

  @override
  String get overviewSettingsOptionText => 'Paramètres';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsAppearanceSection => 'Apparence';

  @override
  String get settingsThemeTitle => 'Thème';

  @override
  String get settingsThemeSystem => 'Paramètre du système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeBlack => 'Noir';

  @override
  String get settingsSaveFailedText => 'Impossible d\'enregistrer le paramètre';

  @override
  String get settingsLanguageTitle => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsNotesSection => 'Notes';

  @override
  String get settingsDateTitle => 'Format de date';

  @override
  String get settingsDateIso => 'Année-mois-jour';

  @override
  String get settingsDateRegional => 'Régional';

  @override
  String get settingsDateRelative => 'Relatif';

  @override
  String get dateJustNow => 'à l\'instant';

  @override
  String dateMinutesAgo(int count) {
    return 'il y a $count min';
  }

  @override
  String dateHoursAgo(int count) {
    return 'il y a $count h';
  }

  @override
  String dateDaysAgo(int count) {
    return 'il y a $count j';
  }

  @override
  String get settingsSwipeTitle => 'Actions de balayage';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Balayer à droite pour modifier, à gauche pour supprimer';

  @override
  String get settingsSwipeEditTowardStart =>
      'Balayer à gauche pour modifier, à droite pour supprimer';

  @override
  String get settingsConfirmDeleteTitle => 'Demander avant de supprimer';

  @override
  String get deleteNoteQuestion => 'Supprimer cette note ?';

  @override
  String get deleteNoteButton => 'Supprimer';

  @override
  String get settingsEnterSendsTitle => 'La touche Entrée enregistre la note';

  @override
  String get settingsEnterSendsSubtitle =>
      'Désactivé, Entrée commence une nouvelle ligne';

  @override
  String get settingsTextSizeTitle => 'Taille du texte';

  @override
  String get settingsTextSizeSmall => 'Petite';

  @override
  String get settingsTextSizeNormal => 'Par défaut';

  @override
  String get settingsTextSizeLarge => 'Grande';

  @override
  String get settingsTextSizeLargest => 'Très grande';

  @override
  String get settingsCompactListTitle => 'Liste compacte';

  @override
  String get settingsCompactListSubtitle => 'Moins d\'espace entre les notes';

  @override
  String get discardEditQuestion =>
      'Abandonner vos modifications de la note en cours ?';

  @override
  String get discardEditButton => 'Abandonner';

  @override
  String get keepEditingButton => 'Continuer';

  @override
  String overviewEditingLabel(String date) {
    return 'Modification de la note · $date';
  }

  @override
  String get overviewSendTooltip => 'Enregistrer la note';

  @override
  String get overviewCancelEditTooltip => 'Annuler la modification';

  @override
  String get overviewDateFilterClear => 'Retirer le filtre de date';

  @override
  String get overviewNotificationSavedHidden =>
      'Enregistrée, masquée par le filtre actuel';

  @override
  String get overviewNotificationShowButton => 'Afficher';

  @override
  String get noteActionEdit => 'Modifier';

  @override
  String get overviewNotificationEditedText => 'Note modifiée';

  @override
  String get retry => 'Réessayer';

  @override
  String get failedSaveText =>
      'Impossible d\'enregistrer la note. Votre texte est toujours dans le champ ; réessayez.';

  @override
  String get failedDeleteText =>
      'Impossible de supprimer la note. Elle est de retour dans la liste ; réessayez.';

  @override
  String get failedUndoText =>
      'Impossible d\'annuler. Touchez Réessayer pour recommencer.';

  @override
  String get failedCopyText =>
      'Impossible de copier la note dans le presse-papiers. Réessayez.';

  @override
  String get failedFileWriteText =>
      'Impossible d\'écrire le fichier de sauvegarde. Réessayez ou choisissez un autre emplacement.';

  @override
  String get failedFileReadText =>
      'Impossible de lire ce fichier. Réessayez ou choisissez un autre fichier.';

  @override
  String get failedImportStoreText =>
      'Impossible d\'enregistrer les notes importées ; rien n\'a changé. Réessayez.';

  @override
  String get overviewAboutOptionText => 'À propos';

  @override
  String get howItWorksTitle => 'Mode d\'emploi';

  @override
  String get howItWorksIntro => 'Voici comment fonctionne Octimemo :';

  @override
  String get howItWorksWrite =>
      'Écrivez dans le champ en bas, puis touchez la flèche pour enregistrer. Entrée commence une nouvelle ligne.';

  @override
  String get howItWorksWriteEnterSends =>
      'Écrivez dans le champ en bas, puis appuyez sur Entrée ou touchez la flèche pour enregistrer.';

  @override
  String get howItWorksUndo =>
      'Annuler, dans le message qui suit, rétablit une note supprimée.';

  @override
  String get howItWorksLongPress =>
      'Appuyez longuement sur une note pour la modifier, la copier ou la supprimer.';

  @override
  String get howItWorksOptions =>
      'Options dans la barre du bas : sauvegarde, paramètres et ce guide.';

  @override
  String get howItWorksSearch => 'Recherchez dans vos notes.';

  @override
  String get howItWorksDate => 'Affichez seulement les notes d\'un jour.';

  @override
  String get overviewClearFiltersButton => 'Effacer les filtres';
}
