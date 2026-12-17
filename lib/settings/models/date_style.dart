import 'package:intl/intl.dart';
import 'package:octimemo/l10n/app_localizations.dart';

/// How a note's creation date reads. Stored by [name]: renaming a value
/// resets it to the default for whoever had it set.
enum DateStyle {
  /// `2026-12-10 09:05`, the same everywhere.
  iso,

  /// The date and time as the language writes them.
  regional,

  /// How long ago (`5 min ago`) for the last week, [regional] before that.
  relative;

  /// The stored [name] as a style; anything unknown is [iso].
  static DateStyle parse(String? name) => values.asNameMap()[name] ?? iso;

  static const _recent = Duration(days: 7);

  /// The calendar [day] alone, as this style writes dates: `2026-12-10`
  /// for [iso], the language's medium date (`Dec 10, 2026`) otherwise.
  String formatDay(DateTime day, {required String locale}) => switch (this) {
        iso => DateFormat('yyyy-MM-dd').format(day),
        regional || relative => DateFormat.yMMMd(locale).format(day),
      };

  /// [created] in this style, as read at [now] in [locale]. [use24h] is the
  /// phone's 24-hour setting; when false the language decides.
  String format(
    DateTime created, {
    required DateTime now,
    required String locale,
    required bool use24h,
    required AppLocalizations l10n,
  }) {
    switch (this) {
      case iso:
        return DateFormat('yyyy-MM-dd HH:mm').format(created);
      case regional:
        final date = DateFormat.yMd(locale).format(created);
        final time = (use24h ? DateFormat.Hm(locale) : DateFormat.jm(locale))
            .format(created);
        return '$date $time';
      case relative:
        final ago = now.difference(created);
        if (ago >= _recent) {
          return regional.format(
            created,
            now: now,
            locale: locale,
            use24h: use24h,
            l10n: l10n,
          );
        }
        if (ago.inDays > 0) return l10n.dateDaysAgo(ago.inDays);
        if (ago.inHours > 0) return l10n.dateHoursAgo(ago.inHours);
        if (ago.inMinutes > 0) return l10n.dateMinutesAgo(ago.inMinutes);
        return l10n.dateJustNow;
    }
  }
}
