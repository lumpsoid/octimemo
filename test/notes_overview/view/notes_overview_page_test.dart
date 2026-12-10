import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

import '../../helpers/fakes.dart';
import '../../helpers/helpers.dart';

void main() {
  const note =
      Note(id: 1, body: 'stored note', dateCreated: 1, dateModified: 1);

  testWidgets('shows the notes from Deps.current', (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(const NotesOverviewScreen());
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('works again after the page is unmounted and remounted',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(const NotesOverviewScreen());
    await tester.pumpAndSettle();
    await tester.pumpApp(const SizedBox());
    await tester.pumpApp(const NotesOverviewScreen());
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('a new note takes its id from Deps.now', (tester) async {
    final store = FakeNotesStore();
    final deps = useFakeDeps(notes: store);

    await tester.pumpApp(const NotesOverviewScreen());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hello');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();

    expect(
      await store.loadAll(),
      [Note.create(body: 'hello', now: deps.now())],
    );
  });
}
