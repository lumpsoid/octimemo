import 'package:flutter/material.dart';

/// Which theme the app shows. Stored by [name]: renaming a value resets it
/// to the default for whoever had it set.
enum ThemeChoice {
  system,
  light,
  dark,

  /// Dark with a pure black background, for OLED screens.
  black;

  /// The stored [name] as a choice; anything unknown is [system].
  static ThemeChoice parse(String? name) => values.asNameMap()[name] ?? system;

  ThemeMode get mode => switch (this) {
        system => ThemeMode.system,
        light => ThemeMode.light,
        dark || black => ThemeMode.dark,
      };

  /// Whether the dark theme has a pure black background.
  bool get pureBlack => this == black;
}
