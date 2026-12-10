import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/settings/settings.dart';

void main() {
  test('nothing stored gives the defaults', () {
    expect(Settings.fromStored(const {}), const Settings());
  });

  test('stored values come back as they were', () {
    const settings = Settings(
      theme: ThemeChoice.black,
      language: Locale('de'),
      dateStyle: DateStyle.relative,
      swipe: SwipeLayout.editTowardStart,
      confirmDelete: true,
      enterSends: true,
      textSize: TextSize.large,
      compactList: true,
    );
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

  test('the system language survives storing', () {
    const settings = Settings(theme: ThemeChoice.dark);
    expect(Settings.fromStored(settings.toStored()), settings);
  });

  test('a language the app is not translated into follows the system', () {
    expect(Settings.fromStored(const {'language': 'xx'}).language, isNull);
  });

  test('withLanguage sets and clears the language', () {
    final german = const Settings().withLanguage(const Locale('de'));
    expect(german.language, const Locale('de'));
    expect(german.withLanguage(null).language, isNull);
  });

  test('swipe layouts edit and delete in opposite directions', () {
    for (final layout in SwipeLayout.values) {
      expect(layout.edit, isNot(layout.delete));
    }
    expect(SwipeLayout.editTowardEnd.edit, DismissDirection.startToEnd);
    expect(SwipeLayout.editTowardStart.edit, DismissDirection.endToStart);
  });

  test('the default text size leaves the phone scaling alone', () {
    const system = TextScaler.linear(1.5);
    expect(TextSize.normal.scale(system), same(system));
    expect(TextSize.small.scale(system).scale(10), closeTo(13.5, 0.001));
  });
}
