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
  String get overviewNotificationEmptyText => 'Typ eerst iets';

  @override
  String get overviewNoNotesText => 'Geen notities';

  @override
  String get overviewImportOptionText => 'Importeren';

  @override
  String get overviewExportOptionText => 'Exporteren';

  @override
  String get overviewNotificationExported => 'Notities geëxporteerd';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notities geïmporteerd',
      one: '1 notitie geïmporteerd',
      zero: 'Geen nieuwe notities om te importeren',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Dit bestand is geen notitieback-up';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Deze back-up is gemaakt met een nieuwere versie van de app';

  @override
  String get overviewNotificationActionFailed =>
      'Er is iets misgegaan. Probeer het opnieuw.';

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
  String get overviewNotificationNotAllLoaded =>
      'Niet alle notities konden worden geladen, dus er is niets gedaan. Probeer het opnieuw.';

  @override
  String get overviewNoMatchesText => 'Geen overeenkomende notities';
}
