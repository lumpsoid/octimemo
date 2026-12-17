import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

class DatePickerButton extends StatelessWidget {
  const DatePickerButton({required this.controller, super.key});

  final OverviewController controller;

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<OverviewState, bool>(
      valueListenable: controller.state,
      selector: (state) => state.filters.date != null,
      builder: (context, dateSelected, _) {
        final onTap = dateSelected
            ? controller.clearDate
            : () async {
                final dateNow = DateTime.now();
                final datePicked = await showDatePicker(
                  context: context,
                  initialDate: dateNow,
                  firstDate: DateTime(2024),
                  lastDate: dateNow,
                );
                if (datePicked == null) {
                  return;
                }
                controller.selectDate(datePicked);
              };

        final buttonIcon =
            dateSelected ? Icons.event_busy : Icons.calendar_month;

        // The tooltip says what a tap does: pick a day, or clear the one
        // picked.
        return IconButton(
          tooltip: dateSelected
              ? context.l10n.overviewDateFilterClear
              : context.l10n.overviewDatePickerLabel,
          color: ColorScheme.of(context).onSurfaceVariant,
          icon: Icon(buttonIcon),
          padding: const EdgeInsets.fromLTRB(8, 0, 20, 0),
          onPressed: onTap,
        );
      },
    );
  }
}
