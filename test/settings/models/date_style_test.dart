import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:octimemo/l10n/app_localizations.dart';
import 'package:octimemo/settings/settings.dart';

void main() {
  setUpAll(initializeDateFormatting);

  final en = lookupAppLocalizations(const Locale('en'));
  final now = DateTime(2026, 12, 10, 9, 5);

  String format(
    DateStyle style,
    DateTime created, {
    String locale = 'en',
    bool use24h = false,
  }) =>
      style.format(
        created,
        now: now,
        locale: locale,
        use24h: use24h,
        l10n: en,
      );

  test('formatDay writes the day alone', () {
    final day = DateTime(2026, 3, 4);
    expect(DateStyle.iso.formatDay(day, locale: 'en'), '2026-03-04');
    expect(DateStyle.regional.formatDay(day, locale: 'en'), 'Mar 4, 2026');
    expect(DateStyle.relative.formatDay(day, locale: 'en'), 'Mar 4, 2026');
  });

  test('iso pads every field', () {
    expect(
      format(DateStyle.iso, DateTime(2026, 3, 4, 7, 5)),
      '2026-03-04 07:05',
    );
  });

  test('regional writes the date as the language does', () {
    final created = DateTime(2026, 3, 4, 17, 5);
    expect(format(DateStyle.regional, created), '3/4/2026 5:05 PM');
    expect(format(DateStyle.regional, created, use24h: true), '3/4/2026 17:05');
    expect(format(DateStyle.regional, created, locale: 'de'), '4.3.2026 17:05');
  });

  test('relative counts back from now for the last week', () {
    expect(format(DateStyle.relative, now), 'just now');
    expect(
      format(DateStyle.relative, now.subtract(const Duration(seconds: 59))),
      'just now',
    );
    expect(
      format(DateStyle.relative, now.subtract(const Duration(minutes: 5))),
      '5 min ago',
    );
    expect(
      format(DateStyle.relative, now.subtract(const Duration(hours: 3))),
      '3 h ago',
    );
    expect(
      format(DateStyle.relative, now.subtract(const Duration(days: 6))),
      '6 d ago',
    );
  });

  test('relative is regional from a week back', () {
    final created = now.subtract(const Duration(days: 7));
    expect(
      format(DateStyle.relative, created),
      format(DateStyle.regional, created),
    );
  });

  test('a date ahead of now (clock changed) reads as just now', () {
    expect(
      format(DateStyle.relative, now.add(const Duration(hours: 1))),
      'just now',
    );
  });

  test('anything unknown parses as iso', () {
    expect(DateStyle.parse('fancy'), DateStyle.iso);
    expect(DateStyle.parse('relative'), DateStyle.relative);
  });
}
