// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Pretraga';

  @override
  String get overviewOptionsMenuLabel => 'Opcije';

  @override
  String get overviewDatePickerLabel => 'Filtriraj po datumu';

  @override
  String get search => 'Pretraga';

  @override
  String get close => 'Zatvori';

  @override
  String get overviewNotificationNoteCopied =>
      'Tekst beleške je kopiran u privremenu memoriju';

  @override
  String get overviewNotificationDeleteText => 'Beleška je obrisana';

  @override
  String get overviewNotificationDeleteUndoButton => 'Poništi';

  @override
  String get overviewGlobalInputHint => 'Unesite svoju belešku...';

  @override
  String get overviewNotificationEmptyText => 'Polje za tekst je prazno';

  @override
  String get overviewNoNotesText => 'Nema beleški';

  @override
  String get overviewImportOptionText => 'Uvezi';

  @override
  String get overviewExportOptionText => 'Izvezi';

  @override
  String get overviewTitleText => 'Beleške';

  @override
  String get overviewTitleFilteredText => 'Filtrirane beleške';

  @override
  String get overviewNotificationExported => 'Beleške su izvezene';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uvezeno je $count beleški',
      few: 'Uvezene su $count beleške',
      one: 'Uvezena je $count beleška',
      zero: 'Nema novih beleški za uvoz',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Ova datoteka nije rezervna kopija beleški';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Ova rezervna kopija je napravljena novijom verzijom aplikacije';

  @override
  String get overviewNotificationActionFailed =>
      'Nešto nije u redu. Pokušajte ponovo.';

  @override
  String get overviewLoadFailedText => 'Nije moguće učitati beleške';

  @override
  String get overviewExportDialogTitle =>
      'Izaberite gde da sačuvate rezervnu kopiju';

  @override
  String get overviewImportDialogTitle =>
      'Izaberite rezervnu kopiju beleški za uvoz';

  @override
  String get overviewLoadingOlderText => 'Učitavanje starijih beleški…';

  @override
  String get overviewOlderFailedText =>
      'Nije moguće učitati starije beleške. Dodirnite da pokušate ponovo.';

  @override
  String get overviewNotificationNotAllLoaded =>
      'Nije moguće učitati sve beleške, pa ništa nije urađeno. Pokušajte ponovo.';
}
