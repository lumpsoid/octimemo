import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:octimemo/l10n/app_localizations.dart';
import 'package:octimemo/settings/models/date_style.dart';
import 'package:octimemo/settings/models/swipe_layout.dart';
import 'package:octimemo/settings/models/text_size.dart';
import 'package:octimemo/settings/models/theme_choice.dart';

/// Everything the user can set, as one immutable value. Each default is
/// how the app behaved before it had settings.
///
/// Stored as strings by key ([Settings.fromStored], [toStored]); a value
/// that is missing or unknown falls back to its default on its own.
final class Settings extends Equatable {
  const Settings({
    this.theme = ThemeChoice.system,
    this.language,
    this.dateStyle = DateStyle.iso,
    this.swipe = SwipeLayout.editTowardEnd,
    this.confirmDelete = false,
    this.enterSends = false,
    this.textSize = TextSize.normal,
    this.compactList = false,
  });

  factory Settings.fromStored(Map<String, String> stored) => Settings(
        theme: ThemeChoice.parse(stored[_themeKey]),
        language: _parseLanguage(stored[_languageKey]),
        dateStyle: DateStyle.parse(stored[_dateStyleKey]),
        swipe: SwipeLayout.parse(stored[_swipeKey]),
        confirmDelete: stored[_confirmDeleteKey] == _yes,
        enterSends: stored[_enterSendsKey] == _yes,
        textSize: TextSize.parse(stored[_textSizeKey]),
        compactList: stored[_compactListKey] == _yes,
      );

  static const _themeKey = 'theme';
  static const _languageKey = 'language';
  static const _dateStyleKey = 'date_style';
  static const _swipeKey = 'swipe';
  static const _confirmDeleteKey = 'confirm_delete';
  static const _enterSendsKey = 'enter_sends';
  static const _textSizeKey = 'text_size';
  static const _compactListKey = 'compact_list';

  /// How a true flag is stored; anything else is false.
  static const _yes = 'true';

  /// Stored for [language] null; not a language code.
  static const _systemLanguage = 'system';

  /// The languages the app is translated into.
  static const languages = AppLocalizations.supportedLocales;

  static Locale? _parseLanguage(String? code) {
    for (final locale in languages) {
      if (locale.languageCode == code) return locale;
    }
    return null;
  }

  final ThemeChoice theme;

  /// The app's language, one of [languages]; null follows the system.
  final Locale? language;

  /// How the notes' dates read.
  final DateStyle dateStyle;

  /// Which way a note is swiped to edit it and which to delete it.
  final SwipeLayout swipe;

  /// Whether deleting a note asks first.
  final bool confirmDelete;

  /// Whether the keyboard's Enter key saves the note instead of starting a
  /// new line.
  final bool enterSends;

  /// How large the notes and the input read.
  final TextSize textSize;

  /// Whether the notes sit closer together, to fit more on screen.
  final bool compactList;

  /// The space above and below each note.
  double get noteSpacing => compactList ? 3 : 10;

  Map<String, String> toStored() => {
        _themeKey: theme.name,
        _languageKey: language?.languageCode ?? _systemLanguage,
        _dateStyleKey: dateStyle.name,
        _swipeKey: swipe.name,
        _confirmDeleteKey: '$confirmDelete',
        _enterSendsKey: '$enterSends',
        _textSizeKey: textSize.name,
        _compactListKey: '$compactList',
      };

  Settings withTheme(ThemeChoice theme) => _copy(theme: theme);

  /// This with [language], one of [languages], or null for the system's.
  Settings withLanguage(Locale? language) {
    assert(
      language == null || languages.contains(language),
      'not a translated language',
    );
    return _copy(language: () => language);
  }

  Settings withDateStyle(DateStyle dateStyle) => _copy(dateStyle: dateStyle);

  Settings withSwipe(SwipeLayout swipe) => _copy(swipe: swipe);

  Settings withConfirmDelete({required bool confirm}) =>
      _copy(confirmDelete: confirm);

  Settings withEnterSends({required bool sends}) => _copy(enterSends: sends);

  Settings withTextSize(TextSize textSize) => _copy(textSize: textSize);

  Settings withCompactList({required bool compact}) =>
      _copy(compactList: compact);

  /// This with the given fields replaced; [language] is a function so it
  /// can be replaced by null.
  Settings _copy({
    ThemeChoice? theme,
    Locale? Function()? language,
    DateStyle? dateStyle,
    SwipeLayout? swipe,
    bool? confirmDelete,
    bool? enterSends,
    TextSize? textSize,
    bool? compactList,
  }) =>
      Settings(
        theme: theme ?? this.theme,
        language: language == null ? this.language : language(),
        dateStyle: dateStyle ?? this.dateStyle,
        swipe: swipe ?? this.swipe,
        confirmDelete: confirmDelete ?? this.confirmDelete,
        enterSends: enterSends ?? this.enterSends,
        textSize: textSize ?? this.textSize,
        compactList: compactList ?? this.compactList,
      );

  @override
  List<Object?> get props => [
        theme,
        language,
        dateStyle,
        swipe,
        confirmDelete,
        enterSends,
        textSize,
        compactList,
      ];
}
