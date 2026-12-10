import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/settings/settings.dart';

void main() {
  test('nothing stored gives the defaults', () {
    expect(Settings.fromStored(const {}), const Settings());
  });

  test('stored values come back as they were', () {
    const settings = Settings(theme: ThemeChoice.black);
    expect(Settings.fromStored(settings.toStored()), settings);
  });

  test('an unknown value falls back to its default alone', () {
    expect(
      Settings.fromStored(const {'theme': 'sepia'}).theme,
      ThemeChoice.system,
    );
  });

  test('withTheme changes only the theme', () {
    expect(
      const Settings().withTheme(ThemeChoice.dark),
      const Settings(theme: ThemeChoice.dark),
    );
  });

  test('black is the dark mode on a pure black background', () {
    expect(ThemeChoice.black.mode, ThemeMode.dark);
    expect(ThemeChoice.black.pureBlack, isTrue);
    expect(ThemeChoice.dark.pureBlack, isFalse);
  });
}
