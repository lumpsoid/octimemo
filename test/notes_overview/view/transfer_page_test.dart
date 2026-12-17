import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/core/notes_codec.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

import '../../helpers/fakes.dart';
import '../../helpers/helpers.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

void main() {
  final stored = _note(1, 'stored note');
  final other = _note(2, 'imported note');

  Future<void> openFromMenu(WidgetTester tester, String option) async {
    await tester.tap(find.widgetWithIcon(IconButton, Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text(option));
    await tester.pumpAndSettle();
  }

  testWidgets('export shows the file and how many notes it saved',
      (tester) async {
    final deps = useFakeDeps(notes: FakeNotesStore([stored]));
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    await openFromMenu(tester, 'Export');

    expect(find.text('Notes exported'), findsOneWidget);
    expect(find.text(exportFileName(deps.now())), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.byType(TransferPage), findsNothing);
    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('import shows what it added and skipped; the list has them',
      (tester) async {
    final files = FakeFiles(
      pickedText: utf8.decode(encodeNotesExport([stored, other])),
    );
    useFakeDeps(notes: FakeNotesStore([stored]), files: files);
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    await openFromMenu(tester, 'Import');

    expect(find.text('Import finished'), findsOneWidget);
    expect(find.text('backup.json'), findsOneWidget);
    expect(find.text('Notes in the file'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2)); // added and skipped

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('imported note'), findsOneWidget);
  });

  testWidgets('says what failed', (tester) async {
    useFakeDeps(files: FakeFiles(pickedText: 'not json'));
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    await openFromMenu(tester, 'Import');

    expect(find.text('This file is not a notes backup'), findsOneWidget);
  });

  testWidgets('a failed export write says so, in the error colour',
      (tester) async {
    useFakeDeps(files: FakeFiles()..fail = true);
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    await openFromMenu(tester, 'Export');

    expect(
      find.textContaining("Couldn't write the backup file"),
      findsOneWidget,
    );
    final icon = tester.widget<Icon>(find.byIcon(Icons.error_outline));
    final context = tester.element(find.byType(TransferPage));
    expect(icon.color, ColorScheme.of(context).error);
  });

  testWidgets('an unreadable import file says so', (tester) async {
    useFakeDeps(files: FakeFiles()..fail = true);
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    await openFromMenu(tester, 'Import');

    expect(find.textContaining("Couldn't read that file"), findsOneWidget);
  });

  testWidgets('closes when the file dialog is cancelled', (tester) async {
    useFakeDeps(notes: FakeNotesStore([stored]));
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    await openFromMenu(tester, 'Import');

    expect(find.byType(TransferPage), findsNothing);
    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('says it waits for the older notes', (tester) async {
    final store = FakeNotesStore([
      for (var i = 1; i <= OverviewController.newestPageSize + 1; i++)
        _note(i, '$i'),
    ]);
    final release = Completer<void>();
    store.holdOlder = release.future;
    useFakeDeps(notes: store);
    await tester.pumpApp(overviewScreen());
    await tester.pump();

    // The older notes' spinner never settles: pump past each transition.
    Future<void> pumpTransition() async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    await tester.tap(find.widgetWithIcon(IconButton, Icons.more_vert));
    await pumpTransition();
    await tester.tap(find.text('Export'));
    await pumpTransition();

    expect(
      find.text('The export will continue once they are loaded.'),
      findsOneWidget,
    );

    release.complete();
    await tester.pump();
    await tester.pump();
    expect(find.text('Notes exported'), findsOneWidget);
    expect(
      find.text('${OverviewController.newestPageSize + 1}'),
      findsOneWidget,
    );
  });
}
