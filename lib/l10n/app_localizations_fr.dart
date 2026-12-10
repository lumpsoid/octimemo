// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Recherche';

  @override
  String get overviewOptionsMenuLabel => 'Options';

  @override
  String get overviewDatePickerLabel => 'Filtrer par date';

  @override
  String get search => 'Rechercher';

  @override
  String get close => 'Fermer';

  @override
  String get overviewNotificationNoteCopied =>
      'Texte de la note copié dans le presse-papiers';

  @override
  String get overviewNotificationDeleteText => 'La note a été supprimée';

  @override
  String get overviewNotificationDeleteUndoButton => 'Annuler';

  @override
  String get overviewGlobalInputHint => 'Entrez votre note...';

  @override
  String get overviewNotificationEmptyText => 'Le champ de texte est vide';

  @override
  String get overviewNoNotesText => 'Pas de notes';

  @override
  String get overviewImportOptionText => 'Importer';

  @override
  String get overviewExportOptionText => 'Exporter';

  @override
  String get overviewTitleText => 'Notes';

  @override
  String get overviewTitleFilteredText => 'Notes filtrées';

  @override
  String get overviewNotificationExported => 'Notes exportées';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes importées',
      one: '1 note importée',
      zero: 'Aucune nouvelle note à importer',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Ce fichier n\'est pas une sauvegarde de notes';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Cette sauvegarde a été créée par une version plus récente de l\'application';

  @override
  String get overviewNotificationActionFailed =>
      'Une erreur s\'est produite. Veuillez réessayer.';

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
  String get overviewNotificationNotAllLoaded =>
      'Toutes les notes n\'ont pas pu être chargées, aucune action n\'a donc été effectuée. Veuillez réessayer.';
}
