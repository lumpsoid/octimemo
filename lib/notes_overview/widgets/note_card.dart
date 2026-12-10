import 'package:flutter/material.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    required this.note,
    required this.controller,
    required this.report,
    super.key,
  });

  final Note note;
  final OverviewController controller;
  final ReportOutcome report;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Dismissible(
        key: Key(note.id.toString()),
        resizeDuration: const Duration(milliseconds: 200),
        background: Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 15),
          child: const Icon(
            Icons.edit_outlined,
            color: Colors.green,
          ),
        ),
        secondaryBackground: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 15),
          child: const Icon(
            Icons.delete_outline,
            color: Colors.red,
          ),
        ),
        // Swipe right edits (the card stays), swipe left deletes.
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            controller.startEdit(note);
            return false;
          }
          return direction == DismissDirection.endToStart;
        },
        // The controller removes the note from state synchronously, before
        // the store call, so the dismissed card leaves the list at once.
        onDismissed: (_) async => report(await controller.delete(note.id)),
        child: InkWell(
          borderRadius: BorderRadius.circular(3),
          overlayColor: WidgetStateProperty.all(
            Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(40),
          ),
          onLongPress: () async => report(await controller.copy(note)),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.getDateCreatedFormatted(),
                  style: TextTheme.of(context).bodySmall!.copyWith(
                        color: ColorScheme.of(context).secondary,
                      ),
                ),
                Text(
                  note.body,
                  style: TextTheme.of(context).bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
