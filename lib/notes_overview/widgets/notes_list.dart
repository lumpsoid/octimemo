import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/settings/models/models.dart';

class NotesList extends StatefulWidget {
  const NotesList({
    required this.controller,
    required this.settings,
    required this.now,
    required this.report,
    super.key,
  });

  final OverviewController controller;
  final ValueListenable<Settings> settings;

  /// The clock, for dates that read relative to now.
  final DateTime Function() now;
  final ReportOutcome report;

  @override
  State<NotesList> createState() => _NotesListState();
}

/// Shows the notes the filters match. Filtering runs as a [FilterPass] in
/// slices of about [_sliceBudget], so a keystroke in the search never waits
/// for a scan of every note: the first slice runs at once and shows the
/// newest matches, the rest run back to back as scheduler tasks between
/// frames, and the list updates again when the pass is done.
///
/// Slices are not tied to frames: on a OnePlus 6 one slice per frame spent
/// about two thirds of each frame on frame work and waiting for vsync, and
/// a full pass over 30000 notes took 150-250 ms instead of about 40.
class _NotesListState extends State<NotesList> {
  /// Filtering time per slice: the longest a keystroke or a frame can wait
  /// for a slice already running.
  static const _sliceBudget = Duration(milliseconds: 4);

  late FilterPass _pass;
  bool _continueScheduled = false;

  @override
  void initState() {
    super.initState();
    final state = widget.controller.state.value;
    _pass = _slice(FilterPass.start(state.notes, state.filters));
    widget.controller.state.addListener(_onState);
    _continueLater();
  }

  @override
  void didUpdateWidget(NotesList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.state.removeListener(_onState);
      widget.controller.state.addListener(_onState);
      _onState();
    }
  }

  @override
  void dispose() {
    widget.controller.state.removeListener(_onState);
    super.dispose();
  }

  /// Starts a new pass when the notes or filters changed; other state
  /// changes (input keystrokes) keep the current one.
  void _onState() {
    final state = widget.controller.state.value;
    final next = FilterPass.start(state.notes, state.filters, previous: _pass);
    if (identical(next, _pass)) return;
    setState(() => _pass = _slice(next));
    _continueLater();
  }

  /// [pass] stepped for about [_sliceBudget].
  static FilterPass _slice(FilterPass pass) {
    final clock = Stopwatch()..start();
    return pass.step(
      pass.all.length,
      enough: () => clock.elapsed >= _sliceBudget,
    );
  }

  /// Runs the rest of the pass as scheduler tasks, one slice each, so input
  /// and frames get their turn between slices. Only the last slice asks for
  /// a rebuild; a pending task carries on with whichever pass is current.
  void _continueLater() {
    if (_continueScheduled || _pass.isDone) return;
    _continueScheduled = true;
    // Animation priority: runs while the search field animates open too.
    SchedulerBinding.instance.scheduleTask(_continue, Priority.animation);
  }

  void _continue() {
    _continueScheduled = false;
    if (!mounted || _pass.isDone) return;
    final next = _slice(_pass);
    if (next.isDone) {
      setState(() => _pass = next);
    } else {
      _pass = next;
      _continueLater();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Settings>(
      valueListenable: widget.settings,
      builder: (context, settings, _) =>
          SelectedBuilder<OverviewState, NotesLoad>(
        valueListenable: widget.controller.state,
        selector: (state) => state.load,
        builder: (context, load, _) => _list(context, load, settings),
      ),
    );
  }

  Widget _list(BuildContext context, NotesLoad load, Settings settings) {
    final pass = _pass;
    final olderPending = load is LoadingOlder || load is OlderFailed;
    if (pass.isDone && pass.length == 0 && !olderPending) {
      final l10n = context.l10n;
      // No notes at all: the empty screen is the introduction. No match
      // under the filters: say so, and offer the way out.
      if (pass.filters.isEmpty) {
        return HowItWorks(
          settings: settings,
          heading: l10n.overviewNoNotesText,
        );
      }
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.overviewNoMatchesText),
            const SizedBox(height: 8),
            TextButton(
              onPressed: widget.controller.clearFilters,
              child: Text(l10n.overviewClearFiltersButton),
            ),
          ],
        ),
      );
    }
    final height = MediaQuery.sizeOf(context).height;

    // Reversed scroll: index 0 is at the bottom and is the newest note, so
    // matches found later (older) are added above, out of view, and so are
    // the older notes when they load.
    return CustomScrollView(
      reverse: true,
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => NoteCard(
              note: pass.newest(index),
              settings: settings,
              now: widget.now,
              controller: widget.controller,
              report: widget.report,
            ),
            childCount: pass.length,
          ),
        ),
        if (olderPending)
          SliverToBoxAdapter(
            child: OlderNotesRow(
              load: load,
              onRetry: () => unawaited(widget.controller.retryOlder()),
            ),
          ),
        SliverToBoxAdapter(child: SizedBox(height: height / 2)),
      ],
    );
  }
}
