import 'package:equatable/equatable.dart';
import 'package:octimemo/settings/models/theme_choice.dart';

/// Everything the user can set, as one immutable value. Each default is
/// how the app behaved before it had settings.
///
/// Stored as strings by key ([Settings.fromStored], [toStored]); a value
/// that is missing or unknown falls back to its default on its own.
final class Settings extends Equatable {
  const Settings({this.theme = ThemeChoice.system});

  factory Settings.fromStored(Map<String, String> stored) => Settings(
        theme: ThemeChoice.parse(stored[_themeKey]),
      );

  static const _themeKey = 'theme';

  final ThemeChoice theme;

  Map<String, String> toStored() => {
        _themeKey: theme.name,
      };

  Settings withTheme(ThemeChoice theme) => Settings(theme: theme);

  @override
  List<Object?> get props => [theme];
}
