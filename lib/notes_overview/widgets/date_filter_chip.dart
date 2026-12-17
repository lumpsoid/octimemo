import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/settings/models/models.dart';

/// While a date filter is active, names its day: tapping it picks another
/// day, its delete icon clears the filter. Shows nothing otherwise.
class DateFilterChip extends StatelessWidget {
  const DateFilterChip({
    required this.controller,
    required this.settings,
    required this.now,
    super.key,
  });

  final OverviewController controller;

  /// How the day reads.
  final ValueListenable<Settings> settings;

  /// The clock, for the date picker.
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<OverviewState, DateTime?>(
      valueListenable: controller.state,
      selector: (state) => state.filters.date?.date,
      builder: (context, day, _) {
        if (day == null) return const SizedBox.shrink();
        final l10n = context.l10n;
        return SelectedBuilder<Settings, DateStyle>(
          valueListenable: settings,
          selector: (settings) => settings.dateStyle,
          builder: (context, style, _) => Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, top: 4),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: InputChip(
                avatar: const Icon(Icons.event),
                label: Text(
                  style.formatDay(
                    day,
                    locale: Localizations.localeOf(context).toString(),
                  ),
                ),
                onPressed: () => pickFilterDate(context, controller, now()),
                onDeleted: controller.clearDate,
                deleteButtonTooltipMessage: l10n.overviewDateFilterClear,
              ),
            ),
          ),
        );
      },
    );
  }
}
