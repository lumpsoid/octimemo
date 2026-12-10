import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_th.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pt'),
    Locale('ru'),
    Locale('sr'),
    Locale('th'),
    Locale('uk'),
    Locale('zh')
  ];

  /// Hint text displayed in the search input field
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get overviewInputSearchHint;

  /// Label for the options menu button
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get overviewOptionsMenuLabel;

  /// Label for the date picker button
  ///
  /// In en, this message translates to:
  /// **'Filter by date'**
  String get overviewDatePickerLabel;

  /// Label for search action
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Label for close action
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @overviewNotificationNoteCopied.
  ///
  /// In en, this message translates to:
  /// **'Note text copied to the clipboard'**
  String get overviewNotificationNoteCopied;

  /// No description provided for @overviewNotificationDeleteText.
  ///
  /// In en, this message translates to:
  /// **'Note was deleted'**
  String get overviewNotificationDeleteText;

  /// No description provided for @overviewNotificationDeleteUndoButton.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get overviewNotificationDeleteUndoButton;

  /// No description provided for @overviewGlobalInputHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your note...'**
  String get overviewGlobalInputHint;

  /// No description provided for @overviewNotificationEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Text field is empty'**
  String get overviewNotificationEmptyText;

  /// No description provided for @overviewNoNotesText.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get overviewNoNotesText;

  /// No description provided for @overviewImportOptionText.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get overviewImportOptionText;

  /// No description provided for @overviewExportOptionText.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get overviewExportOptionText;

  /// No description provided for @overviewTitleText.
  ///
  /// In en, this message translates to:
  /// **'Memos'**
  String get overviewTitleText;

  /// No description provided for @overviewTitleFilteredText.
  ///
  /// In en, this message translates to:
  /// **'Filtered Memos'**
  String get overviewTitleFilteredText;

  /// No description provided for @overviewNotificationExported.
  ///
  /// In en, this message translates to:
  /// **'Notes exported'**
  String get overviewNotificationExported;

  /// No description provided for @overviewNotificationImported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new notes to import} =1{Imported 1 note} other{Imported {count} notes}}'**
  String overviewNotificationImported(int count);

  /// No description provided for @overviewNotificationBackupMalformed.
  ///
  /// In en, this message translates to:
  /// **'This file is not a notes backup'**
  String get overviewNotificationBackupMalformed;

  /// No description provided for @overviewNotificationBackupUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of the app'**
  String get overviewNotificationBackupUnsupported;

  /// No description provided for @overviewNotificationActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get overviewNotificationActionFailed;

  /// No description provided for @overviewLoadFailedText.
  ///
  /// In en, this message translates to:
  /// **'Could not load notes'**
  String get overviewLoadFailedText;

  /// No description provided for @overviewExportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose where to save the backup'**
  String get overviewExportDialogTitle;

  /// No description provided for @overviewImportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a notes backup to import'**
  String get overviewImportDialogTitle;

  /// No description provided for @overviewLoadingOlderText.
  ///
  /// In en, this message translates to:
  /// **'Loading older notes…'**
  String get overviewLoadingOlderText;

  /// No description provided for @overviewOlderFailedText.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load older notes. Tap to retry.'**
  String get overviewOlderFailedText;

  /// No description provided for @overviewNotificationNotAllLoaded.
  ///
  /// In en, this message translates to:
  /// **'Not all notes could be loaded, so nothing was done. Please try again.'**
  String get overviewNotificationNotAllLoaded;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'de',
        'en',
        'es',
        'fr',
        'it',
        'ja',
        'ko',
        'nl',
        'pt',
        'ru',
        'sr',
        'th',
        'uk',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sr':
      return AppLocalizationsSr();
    case 'th':
      return AppLocalizationsTh();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
