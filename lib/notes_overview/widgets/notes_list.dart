import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

class NotesList extends StatelessWidget {
  const NotesList({required this.controller, required this.report, super.key});

  final OverviewController controller;
  final ReportOutcome report;

  @override
  Widget build(BuildContext context) {
    // Select the inputs of the filtering, not its result: input keystrokes
    // change the state but neither of these, so they cost no filter pass
    // and no deep list comparison.
    return SelectedBuilder<OverviewState, (IList<Note>, NoteFilters)>(
      valueListenable: controller.state,
      selector: (state) => (state.notes, state.filters),
      builder: (context, selected, _) {
        final (all, filters) = selected;
        final notes = filters.apply(all);
        if (notes.isEmpty) {
          return Center(child: Text(context.l10n.overviewNoNotesText));
        }
        final height = MediaQuery.sizeOf(context).height;

        // Reversed scroll: index 0 is at the bottom and is the newest note.
        return CustomScrollView(
          reverse: true,
          slivers: [
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => NoteCard(
                  note: notes[notes.length - 1 - index],
                  controller: controller,
                  report: report,
                ),
                childCount: notes.length,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: height / 2)),
          ],
        );
      },
    );
  }
}
