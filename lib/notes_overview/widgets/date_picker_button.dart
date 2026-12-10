import 'package:flutter/material.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

class DatePickerButton extends StatelessWidget {
  const DatePickerButton({required this.viewModel, super.key});

  final NotesOverviewViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: viewModel.filters,
      builder: (context, filters, _) {
        final dateSelected = filters.containsKey(DateFilter);

        final onTap = dateSelected
            ? viewModel.clearDate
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
                viewModel.selectDate(datePicked);
              };

        final buttonIcon =
            dateSelected ? Icons.event_busy : Icons.calendar_month;

        return IconButton(
          color: ColorScheme.of(context).onSurfaceVariant,
          icon: Icon(buttonIcon),
          padding: const EdgeInsets.fromLTRB(8, 0, 20, 0),
          onPressed: onTap,
        );
      },
    );
  }
}
