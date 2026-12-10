import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:octimemo/l10n/app_localizations.dart';
import 'package:octimemo/settings/models/date_style.dart';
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
  });

  factory Settings.fromStored(Map<String, String> stored) => Settings(
        theme: ThemeChoice.parse(stored[_themeKey]),
        language: _parseLanguage(stored[_languageKey]),
        dateStyle: DateStyle.parse(stored[_dateStyleKey]),
      );

  static const _themeKey = 'theme';
  static const _languageKey = 'language';
  static const _dateStyleKey = 'date_style';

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

  Map<String, String> toStored() => {
        _themeKey: theme.name,
        _languageKey: language?.languageCode ?? _systemLanguage,
        _dateStyleKey: dateStyle.name,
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

  /// This with the given fields replaced; [language] is a function so it
  /// can be replaced by null.
  Settings _copy({
    ThemeChoice? theme,
    Locale? Function()? language,
    DateStyle? dateStyle,
  }) =>
      Settings(
        theme: theme ?? this.theme,
        language: language == null ? this.language : language(),
        dateStyle: dateStyle ?? this.dateStyle,
      );

  @override
  List<Object?> get props => [theme, language, dateStyle];
}
