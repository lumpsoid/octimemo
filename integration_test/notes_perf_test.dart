// On-device performance benchmark for large note collections.
//
// Numbers only mean something in profile mode on a real phone:
//
//   flutter drive --profile --flavor development \
//     --driver test_driver/perf_driver.dart \
//     --target integration_test/notes_perf_test.dart
//
// Sizes default to 3650, 7300 and 30000 notes (2 years at 5, 10 and ~40 a
// day); override with --dart-define=PERF_NOTES=1000,50000. Results print to
// the console (lines starting with PERF) and land in build/perf/notes_perf.json.

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:octimemo/app/app.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/sqflite_notes_store.dart';
import 'package:octimemo/io/sqflite_settings_store.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/notes_overview/widgets/action_row.dart';
import 'package:octimemo/settings/settings.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

const _sizes = String.fromEnvironment(
  'PERF_NOTES',
  defaultValue: '3650,7300,30000',
);

/// How many times the search is typed: one word gives only a few
/// keystrokes, too few for a stable median.
const _searchRounds =
    int.fromEnvironment('PERF_SEARCH_ROUNDS', defaultValue: 6);

/// Appears in about one note in ten, so a search narrows the list the way a
/// real one would.
const _rareWord = 'invoice';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final report = <String, dynamic>{};
  binding.reportData = report;

  for (final n in _sizes.split(',').map(int.parse)) {
    testWidgets(
      '$n notes',
      (tester) async {
        final results = <String, Object>{};
        report['notes_$n'] = results;
        void record(String key, Object value) {
          results[key] = value;
          debugPrint('PERF [$n] $key: $value');
        }

        final now = DateTime.now();
        final notes = _generate(n, now);
        final path = join(await getDatabasesPath(), 'perf_$n.db');
        await deleteDatabase(path);
        var store = await SqfliteNotesStore.open(path: path);
        await store.insertAll(notes);
        await store.close();

        // Store: a fresh open each run, as at app start; the newest page,
        // then the notes older than it, as the controller loads them.
        const pageSize = OverviewController.newestPageSize;
        final newestLoads = <int>[];
        final olderLoads = <int>[];
        late List<Note> newest;
        late List<Note> older;
        for (var i = 0; i < 5; i++) {
          store = await SqfliteNotesStore.open(path: path);
          final sw = Stopwatch()..start();
          newest = await store.loadNewest(pageSize);
          newestLoads.add(sw.elapsedMicroseconds);
          sw.reset();
          older = newest.isEmpty
              ? const []
              : await store.loadOlderThan(newest.first.id);
          olderLoads.add(sw.elapsedMicroseconds);
          await store.close();
        }
        record('store.loadNewest', _stats(newestLoads));
        record('store.loadOlderThan', _stats(olderLoads));
        final loaded = [...older, ...newest];

        // How long loading the older notes blocks the main isolate (the
        // longest stall), split into the query, which includes decoding the
        // rows sent over the platform channel, and mapping rows to notes.
        final queries = <int>[];
        final queryStalls = <int>[];
        final maps = <int>[];
        for (var i = 0; i < 5; i++) {
          final db = await openDatabase(path);
          final stalls = _Stalls()..start();
          final sw = Stopwatch()..start();
          final rows = await db.query(
            'notes',
            where: 'id < ?',
            whereArgs: [newest.first.id],
            orderBy: 'id',
          );
          queries.add(sw.elapsedMicroseconds);
          queryStalls.add(stalls.stop());
          sw.reset();
          rows.map(Note.fromDb).toList();
          maps.add(sw.elapsedMicroseconds);
          await db.close();
        }
        record('store.loadOlderThan query', _stats(queries));
        record('store.loadOlderThan query longest stall', _stats(queryStalls));
        record('store.loadOlderThan mapping', _stats(maps));

        // Pure state transitions, as the controller runs them.
        const empty = OverviewState();
        final partial = empty.loadedNewest(newest, pageSize: pageSize);
        final ready = partial.loadedOlder(older);
        final extra = Note.create(body: 'new', now: now);
        final query = ready.withQuery(_rareWord);
        final date = ready.withDate(now.subtract(const Duration(days: 365)));
        record(
          'state.loadedNewest',
          _bench(() => empty.loadedNewest(newest, pageSize: pageSize)),
        );
        record('state.loadedOlder', _bench(() => partial.loadedOlder(older)));
        record('state.withSaved', _bench(() => ready.withSaved(extra)));
        // IList defers an add until the list is next read; the list shows
        // it at once, so time the read too.
        record(
          'state.withSaved then read',
          _bench(() => ready.withSaved(extra).notes[n ~/ 2]),
        );
        record(
          'state.withRemoved',
          _bench(() => ready.withRemoved(loaded[n ~/ 2])),
        );
        record('filter.query', _bench(() => query.visibleNotes));
        record('filter.date', _bench(() => date.visibleNotes));
        // What NotesList's selector does on an input keystroke while filtered.
        for (final (name, state) in [('query', query), ('date', date)]) {
          final shown = state.visibleNotes;
          record(
            'selector on input keystroke, $name filter on',
            _bench(() => shown == state.withInputText('x').visibleNotes),
          );
        }

        // The real app over the real store.
        store = await SqfliteNotesStore.open(path: path);
        Deps.current = Deps(
          notes: store,
          settings: await SqfliteSettingsStore.open(
            path: inMemoryDatabasePath,
          ),
          copyText: copyToSystemClipboard,
          files: const PickerFiles(),
          now: DateTime.now,
        );

        final frames = _Frames()..start();
        final sw = Stopwatch()..start();
        // On a device the real keyboard owns the text input channel, so
        // enterText would type into nothing; route it through the fake.
        tester.testTextInput.register();
        await tester.pumpWidget(const App(settings: Settings()));
        // Wait with the engine driving frames, as in the app, so a stalled
        // main isolate shows as a gap between the spinner's frames.
        final gaps = _FrameGaps(sw)..start();
        final binding = tester.binding as LiveTestWidgetsFlutterBinding;
        final policy = binding.framePolicy;
        binding.framePolicy =
            LiveTestWidgetsFlutterBindingFramePolicy.benchmarkLive;
        while (find.byType(NoteCard).evaluate().isEmpty) {
          if (sw.elapsed > const Duration(seconds: 60)) {
            fail('notes did not show within 60 s');
          }
          await Future<void>.delayed(const Duration(milliseconds: 5));
        }
        final firstNote = sw.elapsedMilliseconds;
        final gap = gaps.stop();
        final list = tester.widget<NotesList>(find.byType(NotesList));
        while (list.controller.state.value.load is! AllLoaded) {
          if (sw.elapsed > const Duration(seconds: 60)) {
            fail('older notes did not load within 60 s');
          }
          await Future<void>.delayed(const Duration(milliseconds: 5));
        }
        final everyNote = sw.elapsedMilliseconds;
        binding.framePolicy = policy;
        await tester.pump();
        record('ui.start to first note (ms)', firstNote);
        record('ui.start to every note loaded (ms)', everyNote);
        record('ui.start longest frame gap to first note (ms)', gap);
        record('ui.start frames', await frames.stop(tester));

        final input = find.descendant(
          of: find.byType(GlobalInputField),
          matching: find.byType(TextField),
        );
        const typed = 'buy milk and call';

        await _typing(tester, input, typed, 'ui.input, no filter', record);
        await tester.enterText(input, '');
        await tester.pumpAndSettle();

        await tester.tap(find.byIcon(Icons.search).first);
        await tester.pumpAndSettle();
        final search = find.descendant(
          of: find.byType(ActionRowOrFilter),
          matching: find.byType(TextField),
        );
        await _typing(
          tester,
          search,
          _rareWord,
          'ui.search',
          record,
          rounds: _searchRounds,
        );
        // The timings only count if the search really narrowed the list.
        expect(tester.widget<TextField>(search).controller!.text, _rareWord);
        final shown = tester.widgetList<NoteCard>(find.byType(NoteCard));
        expect(shown, isNotEmpty);
        expect(shown.every((card) => card.note.body.contains(_rareWord)), true);
        await _typing(
          tester,
          input,
          typed,
          'ui.input, query filter on',
          record,
        );

        await tester.pumpWidget(const SizedBox());
        await store.close();
        await deleteDatabase(path);
      },
      // A locked or dark screen gives no frames, so pump() would wait
      // forever; fail instead.
      timeout: const Timeout(Duration(minutes: 5)),
    );
  }
}

/// Types [text] into [field] one character at a time, [rounds] times, and
/// records each keystroke's time (the change handler plus the frame it
/// causes), its time until [_settle]d (work the keystroke left for later,
/// such as a filter run in slices, is done) and the engine's frame timings
/// while typing. Between rounds the field is
/// cleared, untimed and with its frames left out.
Future<void> _typing(
  WidgetTester tester,
  Finder field,
  String text,
  String label,
  void Function(String key, Object value) record, {
  int rounds = 1,
}) async {
  final times = <int>[];
  final handlerTimes = <int>[];
  final settledTimes = <int>[];
  final byLength = [for (var i = 0; i < text.length; i++) <int>[]];
  final frames = _Frames();
  for (var round = 0; round < rounds; round++) {
    if (round > 0) {
      await tester.enterText(field, '');
      await tester.pumpAndSettle();
    }
    frames.start();
    for (var i = 1; i <= text.length; i++) {
      final sw = Stopwatch()..start();
      await tester.enterText(field, text.substring(0, i));
      handlerTimes.add(sw.elapsedMicroseconds);
      await tester.pump();
      times.add(sw.elapsedMicroseconds);
      byLength[i - 1].add(sw.elapsedMicroseconds);
      await _settle(tester, sw);
      settledTimes.add(sw.elapsedMicroseconds);
    }
    await frames.pause(tester);
  }
  record('$label keystroke', _stats(times));
  if (rounds > 1) {
    // Median per typed length: the first characters match most notes.
    final medians = [for (final t in byLength) _median(t)];
    record('$label keystroke median by length', medians.join(' / '));
  }
  record('$label keystroke handler only', _stats(handlerTimes));
  record('$label keystroke to settled', _stats(settledTimes));
  record('$label frames', frames.summary());
}

/// Waits, with the engine driving frames as it does in the app, until the
/// work a keystroke left behind is done: no scheduler task above idle
/// priority is pending and no frame is scheduled; at most until [sw] reads
/// 2 s. Pumping instead runs only the frames the test asks for, which made
/// work spread over frames look about 60% slower than in the app.
Future<void> _settle(WidgetTester tester, Stopwatch sw) async {
  final binding = tester.binding as LiveTestWidgetsFlutterBinding;
  final policy = binding.framePolicy;
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.benchmarkLive;
  final scheduler = SchedulerBinding.instance;
  const cap = Duration(seconds: 2);
  try {
    while (sw.elapsed < cap) {
      // Runs only after every pending task of higher priority.
      await scheduler.scheduleTask(() {}, Priority.idle).timeout(cap);
      if (!scheduler.hasScheduledFrame) break;
      await scheduler.endOfFrame.timeout(cap);
    }
  } finally {
    binding.framePolicy = policy;
  }
}

/// Collects the engine's [FrameTiming]s between [start] and [pause] or
/// [stop]. Needs no VM service connection, unlike `watchPerformance`.
class _Frames {
  final _timings = <FrameTiming>[];

  void _collect(List<FrameTiming> timings) => _timings.addAll(timings);

  void start() => SchedulerBinding.instance.addTimingsCallback(_collect);

  /// Stops collecting; [start] resumes into the same timings.
  Future<void> pause(WidgetTester tester) async {
    // The engine reports timings in batches; let the last batch arrive.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await tester.pump();
    SchedulerBinding.instance.removeTimingsCallback(_collect);
  }

  /// Stops collecting and returns the [summary].
  Future<String> stop(WidgetTester tester) async {
    await pause(tester);
    return summary();
  }

  /// Build / raster ms (median / p90 / max), and how many frames overran a
  /// 60 Hz budget (16.7 ms total span).
  String summary() {
    if (_timings.isEmpty) return 'no frames';
    final build = [for (final t in _timings) t.buildDuration.inMicroseconds];
    final raster = [for (final t in _timings) t.rasterDuration.inMicroseconds];
    final slow = _timings
        .where((t) => t.totalSpan > const Duration(microseconds: 16667))
        .length;
    return 'build ${_stats(build)}, raster ${_stats(raster)}, '
        '$slow of ${_timings.length} over 16.7 ms';
  }
}

/// The longest time the main isolate went without running a 1 ms timer
/// between [start] and [stop], in microseconds.
class _Stalls {
  final _clock = Stopwatch();
  Timer? _timer;
  var _last = 0;
  var _longest = 0;

  void _tick() {
    final now = _clock.elapsedMicroseconds;
    _longest = max(_longest, now - _last);
    _last = now;
  }

  void start() {
    _clock.start();
    _timer = Timer.periodic(const Duration(milliseconds: 1), (_) => _tick());
  }

  int stop() {
    _tick();
    _timer?.cancel();
    return _longest;
  }
}

/// The longest gap between two frames' vsync times between [start] and
/// [stop], in ms, and when (on [_clock]) the frame that ended it ran. Only
/// meaningful while something animates.
class _FrameGaps {
  _FrameGaps(this._clock);

  final Stopwatch _clock;
  Duration? _last;
  var _longest = Duration.zero;
  var _longestAt = 0;
  var _active = false;

  void start() {
    _active = true;
    // A persistent callback cannot be removed; [_active] retires it.
    SchedulerBinding.instance.addPersistentFrameCallback((timeStamp) {
      if (!_active) return;
      if (_last case final last?) {
        final gap = timeStamp - last;
        if (gap > _longest) {
          _longest = gap;
          _longestAt = _clock.elapsedMilliseconds;
        }
      }
      _last = timeStamp;
    });
  }

  String stop() {
    _active = false;
    final ms = (_longest.inMicroseconds / 1000).toStringAsFixed(1);
    return '$ms, ending at $_longestAt ms';
  }
}

/// Runs [action] repeatedly for about half a second and summarises the runs.
String _bench(Object? Function() action) {
  final times = <int>[];
  final total = Stopwatch()..start();
  while (times.length < 5 ||
      (times.length < 200 && total.elapsedMilliseconds < 500)) {
    final sw = Stopwatch()..start();
    action();
    times.add(sw.elapsedMicroseconds);
  }
  return _stats(times);
}

String _median(List<int> micros) =>
    ((([...micros]..sort())[micros.length ~/ 2]) / 1000).toStringAsFixed(1);

String _stats(List<int> micros) {
  final sorted = [...micros]..sort();
  String ms(int us) => (us / 1000).toStringAsFixed(2);
  final p90 = sorted[((sorted.length - 1) * 0.9).round()];
  return '${ms(sorted[sorted.length ~/ 2])} / ${ms(p90)} / ${ms(sorted.last)}'
      ' (${sorted.length} runs)';
}

/// [n] notes spread evenly over the two years before [now], 3 to 80 words
/// each.
List<Note> _generate(int n, DateTime now) {
  const words = [
    'call',
    'mom',
    'buy',
    'milk',
    'meeting',
    'tomorrow',
    'idea',
    'app',
    'remember',
    'book',
    'doctor',
    'pay',
    'rent',
    'gym',
    'read',
    'article',
    'fix',
    'bike',
    'project',
    'notes',
    'trip',
    'tickets',
    'gift',
    'birthday',
  ];
  final random = Random(42);
  final end = now.microsecondsSinceEpoch;
  const span = 2 * 365 * Duration.microsecondsPerDay;
  final step = span ~/ n;
  return [
    for (var i = 0; i < n; i++)
      () {
        final at = end - span + i * step;
        final body = [
          for (var w = 3 + random.nextInt(78); w > 0; w--)
            switch (random.nextInt(250)) {
              0 => _rareWord,
              _ => words[random.nextInt(words.length)],
            },
        ].join(' ');
        return Note(id: at, body: body, dateCreated: at, dateModified: at);
      }(),
  ];
}
