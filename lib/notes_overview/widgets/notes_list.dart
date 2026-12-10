import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

class NotesList extends StatefulWidget {
  const NotesList({required this.controller, required this.report, super.key});

  final OverviewController controller;
  final ReportOutcome report;

  @override
  State<NotesList> createState() => _NotesListState();
}

class _NotesListState extends State<NotesList> {
  /// The last filter result, kept so a narrowing search keystroke filters
  /// only the notes still shown.
  VisibleNotes? _visible;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final report = widget.report;
    // Select the inputs of the filtering, not its result: input keystrokes
    // change the state but neither of these, so they cost no filter pass
    // and no deep list comparison.
    return SelectedBuilder<OverviewState, (IList<Note>, NoteFilters)>(
      valueListenable: controller.state,
      selector: (state) => (state.notes, state.filters),
      builder: (context, selected, _) {
        final (all, filters) = selected;
        final visible = _visible =
            _visible?.update(all, filters) ?? VisibleNotes.of(all, filters);
        final notes = visible.notes;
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
