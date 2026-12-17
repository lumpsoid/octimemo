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
  /// **'Search notes…'**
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
  /// **'Copied to clipboard'**
  String get overviewNotificationNoteCopied;

  /// No description provided for @overviewNotificationDeleteText.
  ///
  /// In en, this message translates to:
  /// **'Note deleted'**
  String get overviewNotificationDeleteText;

  /// No description provided for @overviewNotificationDeleteUndoButton.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get overviewNotificationDeleteUndoButton;

  /// No description provided for @overviewGlobalInputHint.
  ///
  /// In en, this message translates to:
  /// **'Write a note…'**
  String get overviewGlobalInputHint;

  /// Shown in place of the list when there are no notes at all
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

  /// No description provided for @transferFailedBackupMalformed.
  ///
  /// In en, this message translates to:
  /// **'This file is not a notes backup'**
  String get transferFailedBackupMalformed;

  /// No description provided for @transferFailedBackupUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of the app. Update the app to import it.'**
  String get transferFailedBackupUnsupported;

  /// No description provided for @overviewLoadFailedText.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load notes'**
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

  /// No description provided for @transferFailedNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load all notes, so nothing changed. Try again.'**
  String get transferFailedNotLoaded;

  /// Shown in place of the list when a search or date filter matches no note
  ///
  /// In en, this message translates to:
  /// **'No matching notes'**
  String get overviewNoMatchesText;

  /// No description provided for @transferExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export notes'**
  String get transferExportTitle;

  /// No description provided for @transferImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import notes'**
  String get transferImportTitle;

  /// No description provided for @transferExportWaitingHint.
  ///
  /// In en, this message translates to:
  /// **'The export will continue once they are loaded.'**
  String get transferExportWaitingHint;

  /// No description provided for @transferImportWaitingHint.
  ///
  /// In en, this message translates to:
  /// **'The import will continue once they are loaded.'**
  String get transferImportWaitingHint;

  /// No description provided for @transferImportingText.
  ///
  /// In en, this message translates to:
  /// **'Importing notes…'**
  String get transferImportingText;

  /// No description provided for @transferExportedText.
  ///
  /// In en, this message translates to:
  /// **'Notes exported'**
  String get transferExportedText;

  /// No description provided for @transferImportedText.
  ///
  /// In en, this message translates to:
  /// **'Import finished'**
  String get transferImportedText;

  /// No description provided for @transferStatFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get transferStatFile;

  /// No description provided for @transferStatNotesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notes saved'**
  String get transferStatNotesSaved;

  /// No description provided for @transferStatNotesInFile.
  ///
  /// In en, this message translates to:
  /// **'Notes in the file'**
  String get transferStatNotesInFile;

  /// No description provided for @transferStatNotesAdded.
  ///
  /// In en, this message translates to:
  /// **'New notes added'**
  String get transferStatNotesAdded;

  /// No description provided for @transferStatNotesSkipped.
  ///
  /// In en, this message translates to:
  /// **'Already here, skipped'**
  String get transferStatNotesSkipped;

  /// No description provided for @transferDoneButton.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get transferDoneButton;

  /// No description provided for @overviewSettingsOptionText.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get overviewSettingsOptionText;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeTitle;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get settingsThemeBlack;

  /// No description provided for @settingsSaveFailedText.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the setting'**
  String get settingsSaveFailedText;

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageTitle;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsNotesSection.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get settingsNotesSection;

  /// No description provided for @settingsDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get settingsDateTitle;

  /// No description provided for @settingsDateIso.
  ///
  /// In en, this message translates to:
  /// **'Year-month-day'**
  String get settingsDateIso;

  /// No description provided for @settingsDateRegional.
  ///
  /// In en, this message translates to:
  /// **'Regional'**
  String get settingsDateRegional;

  /// No description provided for @settingsDateRelative.
  ///
  /// In en, this message translates to:
  /// **'Relative'**
  String get settingsDateRelative;

  /// No description provided for @dateJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get dateJustNow;

  /// A note's date, minutes ago; abbreviated so no plural forms are needed
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String dateMinutesAgo(int count);

  /// A note's date, hours ago; abbreviated so no plural forms are needed
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String dateHoursAgo(int count);

  /// A note's date, days ago; abbreviated so no plural forms are needed
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String dateDaysAgo(int count);

  /// No description provided for @settingsSwipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe actions'**
  String get settingsSwipeTitle;

  /// Swipe layout where swiping toward the end of the line edits. Name the physical directions as the language's script runs: right/left in left-to-right languages, left/right in right-to-left ones
  ///
  /// In en, this message translates to:
  /// **'Swipe right to edit, left to delete'**
  String get settingsSwipeEditTowardEnd;

  /// Swipe layout where swiping toward the start of the line edits; the mirror of settingsSwipeEditTowardEnd
  ///
  /// In en, this message translates to:
  /// **'Swipe left to edit, right to delete'**
  String get settingsSwipeEditTowardStart;

  /// No description provided for @settingsConfirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask before deleting'**
  String get settingsConfirmDeleteTitle;

  /// No description provided for @deleteNoteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this note?'**
  String get deleteNoteQuestion;

  /// No description provided for @deleteNoteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteNoteButton;

  /// No description provided for @settingsEnterSendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter key saves the note'**
  String get settingsEnterSendsTitle;

  /// No description provided for @settingsEnterSendsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When off, Enter starts a new line'**
  String get settingsEnterSendsSubtitle;

  /// No description provided for @settingsTextSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get settingsTextSizeTitle;

  /// No description provided for @settingsTextSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get settingsTextSizeSmall;

  /// No description provided for @settingsTextSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get settingsTextSizeNormal;

  /// No description provided for @settingsTextSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get settingsTextSizeLarge;

  /// No description provided for @settingsTextSizeLargest.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get settingsTextSizeLargest;

  /// No description provided for @settingsCompactListTitle.
  ///
  /// In en, this message translates to:
  /// **'Compact list'**
  String get settingsCompactListTitle;

  /// No description provided for @settingsCompactListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Less space between notes'**
  String get settingsCompactListSubtitle;

  /// Dialog shown when the user starts editing another note while the open edit has unsaved changes
  ///
  /// In en, this message translates to:
  /// **'Discard your changes to the note being edited?'**
  String get discardEditQuestion;

  /// No description provided for @discardEditButton.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardEditButton;

  /// No description provided for @keepEditingButton.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditingButton;

  /// Shown above the input while a note is being edited; date is the note's creation date in the user's date style
  ///
  /// In en, this message translates to:
  /// **'Editing note · {date}'**
  String overviewEditingLabel(String date);

  /// Tooltip and screen-reader label of the send button that saves the input as a note
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get overviewSendTooltip;

  /// Tooltip and screen-reader label of the button that stops editing a note without saving
  ///
  /// In en, this message translates to:
  /// **'Cancel editing'**
  String get overviewCancelEditTooltip;

  /// Tooltip of the date filter chip and of the date button while a date filter is active: tapping removes the filter
  ///
  /// In en, this message translates to:
  /// **'Clear date filter'**
  String get overviewDateFilterClear;

  /// Snackbar after saving a note that the active search or date filter hides from the list
  ///
  /// In en, this message translates to:
  /// **'Saved, hidden by the current filter'**
  String get overviewNotificationSavedHidden;

  /// Snackbar action that clears search and the date filter so the saved note shows
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get overviewNotificationShowButton;

  /// Entry in a note's action sheet (opened by long-pressing the note) that puts the note in the input for editing
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get noteActionEdit;

  /// Snackbar after an edit is saved; it offers Undo
  ///
  /// In en, this message translates to:
  /// **'Note updated'**
  String get overviewNotificationEditedText;

  /// Button that tries a failed action again
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Snackbar: storing a new note or an edit failed; the text is still in the input
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the note. Your text is still in the field; try again.'**
  String get failedSaveText;

  /// Snackbar: deleting a note failed; the note is back in the list
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the note. It\'s back in the list; try again.'**
  String get failedDeleteText;

  /// Snackbar: undoing a delete or edit failed; it offers Retry
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t undo. Tap Retry to try again.'**
  String get failedUndoText;

  /// Snackbar: copying a note to the clipboard failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t copy the note to the clipboard. Try again.'**
  String get failedCopyText;

  /// Transfer page: writing the export file failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write the backup file. Try again, or choose another place to save it.'**
  String get failedFileWriteText;

  /// Transfer page: reading the picked backup file failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that file. Try again, or choose another file.'**
  String get failedFileReadText;

  /// Transfer page: storing the imported notes failed; none were stored
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t store the imported notes, so nothing changed. Try again.'**
  String get failedImportStoreText;

  /// Options sheet entry that shows the app's name, version and licences
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get overviewAboutOptionText;

  /// Title of the app introduction, and its entry in the options sheet
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorksTitle;

  /// Line under 'No notes' that introduces the steps of the app introduction
  ///
  /// In en, this message translates to:
  /// **'Here\'s how Octimemo works:'**
  String get howItWorksIntro;

  /// Introduction step when Enter starts a new line: how to write and save a note; 'the arrow' is the send button
  ///
  /// In en, this message translates to:
  /// **'Write in the field at the bottom, then tap the arrow to save. Enter starts a new line.'**
  String get howItWorksWrite;

  /// Introduction step when Enter saves the note; 'the arrow' is the send button
  ///
  /// In en, this message translates to:
  /// **'Write in the field at the bottom, then press Enter or tap the arrow to save.'**
  String get howItWorksWriteEnterSends;

  /// Introduction: follows the swipe directions; the message after a delete offers Undo
  ///
  /// In en, this message translates to:
  /// **'Undo in the message that follows brings a deleted note back.'**
  String get howItWorksUndo;

  /// Introduction step: long-pressing a note opens its actions
  ///
  /// In en, this message translates to:
  /// **'Long-press a note to edit, copy or delete it.'**
  String get howItWorksLongPress;

  /// Introduction step: the options button in the bottom bar
  ///
  /// In en, this message translates to:
  /// **'Options in the bar below: backup, settings and this guide.'**
  String get howItWorksOptions;

  /// Introduction step: the search button in the bottom bar
  ///
  /// In en, this message translates to:
  /// **'Search your notes.'**
  String get howItWorksSearch;

  /// Introduction step: the date filter button in the bottom bar
  ///
  /// In en, this message translates to:
  /// **'Show only the notes of one day.'**
  String get howItWorksDate;

  /// Button under 'No matching notes' that closes search and clears the date filter
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get overviewClearFiltersButton;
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
