// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Cerca';

  @override
  String get overviewOptionsMenuLabel => 'Opzioni';

  @override
  String get overviewDatePickerLabel => 'Filtra per data';

  @override
  String get search => 'Cerca';

  @override
  String get close => 'Chiudi';

  @override
  String get overviewNotificationNoteCopied =>
      'Testo della nota copiato negli appunti';

  @override
  String get overviewNotificationDeleteText => 'Nota eliminata';

  @override
  String get overviewNotificationDeleteUndoButton => 'Annulla';

  @override
  String get overviewGlobalInputHint => 'Inserisci la tua nota...';

  @override
  String get overviewNotificationEmptyText => 'Il campo di testo è vuoto';

  @override
  String get overviewNoNotesText => 'Nessuna nota';

  @override
  String get overviewImportOptionText => 'Importa';

  @override
  String get overviewExportOptionText => 'Esporta';

  @override
  String get overviewTitleText => 'Note';

  @override
  String get overviewTitleFilteredText => 'Note filtrate';

  @override
  String get overviewNotificationExported => 'Note esportate';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count note importate',
      one: '1 nota importata',
      zero: 'Nessuna nuova nota da importare',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Questo file non è un backup di note';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Questo backup è stato creato con una versione più recente dell\'app';

  @override
  String get overviewNotificationActionFailed =>
      'Qualcosa è andato storto. Riprova.';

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
  String get overviewNotificationNotAllLoaded =>
      'Non è stato possibile caricare tutte le note, quindi non è stato fatto nulla. Riprova.';
}
