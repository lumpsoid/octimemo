import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

/// Opens the date picker on what `OverviewState.datePick` offers at
/// [now] and filters by the day picked, if any.
Future<void> pickFilterDate(
  BuildContext context,
  OverviewController controller,
  DateTime now,
) async {
  final pick = controller.state.value.datePick(now);
  final picked = await showDatePicker(
    context: context,
    initialDate: pick.initial,
    firstDate: pick.first,
    lastDate: pick.last,
    currentDate: now,
    selectableDayPredicate: pick.selectable,
  );
  if (picked != null) controller.selectDate(picked);
}

class DatePickerButton extends StatelessWidget {
  const DatePickerButton({
    required this.controller,
    required this.now,
    super.key,
  });

  final OverviewController controller;

  /// The clock: the picker ends at today unless a note is newer.
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<OverviewState, bool>(
      valueListenable: controller.state,
      selector: (state) => state.filters.date != null,
      builder: (context, dateSelected, _) {
        final onTap = dateSelected
            ? controller.clearDate
            : () => pickFilterDate(context, controller, now());

        final buttonIcon =
            dateSelected ? Icons.event_busy : Icons.calendar_month;

        // The tooltip says what a tap does: pick a day, or clear the one
        // picked.
        return IconButton(
          tooltip: dateSelected
              ? context.l10n.overviewDateFilterClear
              : context.l10n.overviewDatePickerLabel,
          icon: Icon(buttonIcon),
          onPressed: onTap,
          // Styled as its siblings in the action row.
          style: IconButton.styleFrom(
            backgroundColor: ColorScheme.of(context).surfaceContainerLow,
            foregroundColor: ColorScheme.of(context).onSurface,
          ),
        );
      },
    );
  }
}
