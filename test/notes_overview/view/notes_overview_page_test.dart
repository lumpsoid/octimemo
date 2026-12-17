import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/app/app.dart';
import 'package:octimemo/l10n/app_localizations.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/notes_overview/widgets/action_row.dart';
import 'package:octimemo/settings/settings.dart';
import 'package:octimemo/theme/theme.dart';

import '../../helpers/fakes.dart';
import '../../helpers/helpers.dart';

void main() {
  const note =
      Note(id: 1, body: 'stored note', dateCreated: 1, dateModified: 1);

  testWidgets('shows the notes from Deps.current', (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('says there are no notes when the store is empty',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore());

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    expect(find.text('No notes'), findsOneWidget);
    expect(find.text('No matching notes'), findsNothing);
  });

  testWidgets('a failed load offers retry, which loads the notes',
      (tester) async {
    final store = FakeNotesStore([note])..failLoad = true;
    useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load notes"), findsOneWidget);
    expect(find.text('stored note'), findsNothing);

    store.failLoad = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load notes"), findsNothing);
    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('a failed load still reaches the settings', (tester) async {
    useFakeDeps(notes: FakeNotesStore()..failLoad = true);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.byType(SettingsPage), findsOneWidget);
  });

  group('the introduction', () {
    testWidgets('an empty list shows the whole flow', (tester) async {
      useFakeDeps();
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();

      expect(find.text('No notes'), findsOneWidget);
      expect(find.text("Here's how Octimemo works:"), findsOneWidget);
      expect(
        find.text(
          'Write in the field at the bottom, then tap the arrow to save. '
          'Enter starts a new line.',
        ),
        findsOneWidget,
      );
      expect(find.text('Swipe right to edit, left to delete'), findsOneWidget);
      expect(
        find.text('Undo in the message that follows brings a deleted note '
            'back.'),
        findsOneWidget,
      );
      expect(
        find.text('Long-press a note to edit, copy or delete it.'),
        findsOneWidget,
      );
      expect(
        find.text('Options in the bar below: backup, settings and this guide.'),
        findsOneWidget,
      );
      expect(find.text('Search your notes.'), findsOneWidget);
      expect(find.text('Show only the notes of one day.'), findsOneWidget);
    });

    testWidgets('follows the swipe and Enter settings', (tester) async {
      useFakeDeps();
      await tester.pumpApp(
        overviewScreen(
          const Settings(swipe: SwipeLayout.editTowardStart, enterSends: true),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Swipe left to edit, right to delete'), findsOneWidget);
      expect(find.text('Swipe right to edit, left to delete'), findsNothing);
      expect(
        find.text(
          'Write in the field at the bottom, then press Enter or tap the '
          'arrow to save.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('fits the largest text size in the black theme',
        (tester) async {
      useFakeDeps();
      await tester.pumpWidget(
        MaterialApp(
          theme: NotesTheme.black,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: overviewScreen(const Settings(textSize: TextSize.largest)),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      await tester.dragUntilVisible(
        find.text('Show only the notes of one day.'),
        find.byType(HowItWorks),
        const Offset(0, -200),
      );
      expect(find.text('Show only the notes of one day.'), findsOneWidget);
    });

    testWidgets('reads one step at a time, in order', (tester) async {
      useFakeDeps();
      final semantics = tester.ensureSemantics();
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();

      expect(
        find.semantics.byLabel(
          RegExp('^Swipe right to edit, left to delete\nUndo'),
        ),
        findsOne,
      );
      final labels = [
        for (final step in ['Write in', 'Swipe right', 'Long-press', 'Options'])
          tester.getRect(find.textContaining(step)).top,
      ];
      expect(labels, orderedEquals([...labels]..sort()));
      semantics.dispose();
    });

    testWidgets('the options sheet opens it when notes exist', (tester) async {
      useFakeDeps(notes: FakeNotesStore([note]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      expect(find.byType(HowItWorks), findsNothing);

      await tester.tap(find.widgetWithIcon(IconButton, Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('How it works'));
      await tester.pumpAndSettle();

      expect(find.byType(HowItWorksPage), findsOneWidget);
      expect(
        find.text('Long-press a note to edit, copy or delete it.'),
        findsOneWidget,
      );
    });

    testWidgets('no match offers to clear the filters', (tester) async {
      useFakeDeps(notes: FakeNotesStore([note]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithIcon(IconButton, Icons.search));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'zzz');
      await tester.pumpAndSettle();

      expect(find.text('No matching notes'), findsOneWidget);
      expect(find.byType(HowItWorks), findsNothing);
      await tester.tap(find.text('Clear filters'));
      await tester.pumpAndSettle();
      expect(find.text('stored note'), findsOneWidget);
    });
  });

  testWidgets('works again after the page is unmounted and remounted',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.pumpApp(const SizedBox());
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
  });

  testWidgets('a new note takes its id from Deps.now', (tester) async {
    final store = FakeNotesStore();
    final deps = useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hello');
    await tester.pump();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.send));
    await tester.pumpAndSettle();

    expect(
      store.stored,
      [Note.create(body: 'hello', now: deps.now())],
    );
  });

  testWidgets('swipe left deletes at once and undo brings it back',
      (tester) async {
    final store = FakeNotesStore([note]);
    useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.drag(find.text('stored note'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsNothing);
    expect(store.stored, isEmpty);
    expect(find.text('Note deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
    expect(store.stored, hasLength(1));
  });

  testWidgets('swipe right puts the note in the input for editing',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.drag(find.text('stored note'), const Offset(500, 0));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField).first);
    expect(field.controller!.text, 'stored note');
    expect(find.byIcon(Icons.cancel_outlined), findsOneWidget);
  });

  testWidgets('a draft survives editing a note and cancelling', (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'my draft');
    await tester.drag(find.text('stored note'), const Offset(500, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.cancel_outlined));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField).first);
    expect(field.controller!.text, 'my draft');
  });

  testWidgets('editing another note over a changed edit asks first',
      (tester) async {
    const other =
        Note(id: 2, body: 'other note', dateCreated: 2, dateModified: 2);
    useFakeDeps(notes: FakeNotesStore([note, other]));
    String inputText() =>
        tester.widget<TextField>(find.byType(TextField).first).controller!.text;

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.drag(find.text('stored note'), const Offset(500, 0));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'half done');
    await tester.drag(find.text('other note'), const Offset(500, 0));
    await tester.pumpAndSettle();

    expect(
      find.text('Discard your changes to the note being edited?'),
      findsOneWidget,
    );
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(inputText(), 'half done');

    await tester.drag(find.text('other note'), const Offset(500, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(inputText(), 'other note');
  });

  group('the editing label', () {
    final label = find.textContaining('Editing note');

    Future<void> startEditing(WidgetTester tester, FakeNotesStore store) async {
      useFakeDeps(notes: store);
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      expect(label, findsNothing);
      await tester.drag(find.text('stored note'), const Offset(500, 0));
      await tester.pumpAndSettle();
      expect(label, findsOneWidget);
    }

    testWidgets('names the note by date and goes on save', (tester) async {
      final created = DateTime(2026, 12, 1, 9, 5).microsecondsSinceEpoch;
      await startEditing(
        tester,
        FakeNotesStore([note.copyWith(dateCreated: created)]),
      );
      expect(find.text('Editing note · 2026-12-01 09:05'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'changed');
      await tester.tap(find.widgetWithIcon(IconButton, Icons.send));
      await tester.pumpAndSettle();
      expect(label, findsNothing);
    });

    testWidgets('goes on cancel', (tester) async {
      await startEditing(tester, FakeNotesStore([note]));
      await tester.tap(find.byIcon(Icons.cancel_outlined));
      await tester.pumpAndSettle();
      expect(label, findsNothing);
    });

    testWidgets('goes when the note is deleted', (tester) async {
      await startEditing(tester, FakeNotesStore([note]));
      final card = find.descendant(
        of: find.byType(NoteCard),
        matching: find.text('stored note'),
      );
      await tester.drag(card, const Offset(-500, 0));
      await tester.pumpAndSettle();
      expect(label, findsNothing);
    });
  });

  group('the long-press action sheet', () {
    final card = find.descendant(
      of: find.byType(NoteCard),
      matching: find.text('stored note'),
    );

    Future<void> choose(WidgetTester tester, String action) async {
      await tester.longPress(card);
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Copy'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      await tester.tap(find.text(action));
      await tester.pumpAndSettle();
    }

    testWidgets('Edit puts the note in the input', (tester) async {
      useFakeDeps(notes: FakeNotesStore([note]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();

      await choose(tester, 'Edit');
      expect(find.textContaining('Editing note'), findsOneWidget);
    });

    testWidgets('Copy copies the body', (tester) async {
      final clipboard = FakeClipboard();
      useFakeDeps(notes: FakeNotesStore([note]), clipboard: clipboard);
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();

      await choose(tester, 'Copy');
      expect(clipboard.copied, ['stored note']);
    });

    testWidgets('Delete deletes with undo', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();

      await choose(tester, 'Delete');
      expect(store.stored, isEmpty);
      expect(card, findsNothing);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(card, findsOneWidget);
    });

    testWidgets('Delete asks first when the setting says so', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);
      await tester.pumpApp(overviewScreen(const Settings(confirmDelete: true)));
      await tester.pumpAndSettle();

      await choose(tester, 'Delete');
      expect(find.text('Delete this note?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(store.stored, [note]);

      await choose(tester, 'Delete');
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      expect(store.stored, isEmpty);
    });
  });

  group('screen reader actions on a card', () {
    Future<void> perform(WidgetTester tester, String label) async {
      final node = tester.getSemantics(find.byType(NoteCard));
      final action = CustomSemanticsAction(label: label);
      expect(
        node.getSemanticsData().customSemanticsActionIds,
        contains(CustomSemanticsAction.getIdentifier(action)),
      );
      node.owner!.performAction(
        node.id,
        SemanticsAction.customAction,
        CustomSemanticsAction.getIdentifier(action),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('offer edit, copy and delete, each working', (tester) async {
      final store = FakeNotesStore([note]);
      final clipboard = FakeClipboard();
      useFakeDeps(notes: store, clipboard: clipboard);
      final semantics = tester.ensureSemantics();
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();

      expect(
        tester.getSemantics(find.byType(NoteCard)),
        isSemantics(
          customActions: [
            const CustomSemanticsAction(label: 'Edit'),
            const CustomSemanticsAction(label: 'Copy'),
            const CustomSemanticsAction(label: 'Delete'),
          ],
        ),
      );

      await perform(tester, 'Copy');
      expect(clipboard.copied, ['stored note']);

      await perform(tester, 'Edit');
      expect(find.textContaining('Editing note'), findsOneWidget);

      await perform(tester, 'Delete');
      expect(store.stored, isEmpty);
      semantics.dispose();
    });
  });

  testWidgets('an edit can be undone from its snackbar', (tester) async {
    final store = FakeNotesStore([note]);
    useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.drag(find.text('stored note'), const Offset(500, 0));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'rewritten');
    await tester.pump();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.send));
    await tester.pumpAndSettle();

    expect(find.text('Note updated'), findsOneWidget);
    expect(find.text('rewritten'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
    expect(find.text('rewritten'), findsNothing);
    expect(store.stored, [note]);
  });

  testWidgets('a swipe delete that fails puts the card back', (tester) async {
    useFakeDeps(notes: FakeNotesStore([note])..failWrites = true);
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.drag(find.text('stored note'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('stored note'), findsOneWidget);
  });

  group('failures say what failed', () {
    testWidgets('a failed save keeps the text and says so', (tester) async {
      final store = FakeNotesStore()..failWrites = true;
      useFakeDeps(notes: store);
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'keep me');
      await tester.pump();
      await tester.tap(find.widgetWithIcon(IconButton, Icons.send));
      await tester.pumpAndSettle();

      expect(find.textContaining("Couldn't save the note"), findsOneWidget);
      expect(find.text('keep me'), findsOneWidget);
    });

    testWidgets('a failed copy says so', (tester) async {
      useFakeDeps(
        notes: FakeNotesStore([note]),
        clipboard: FakeClipboard()..fail = true,
      );
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.longPress(find.text('stored note'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();

      expect(find.textContaining("Couldn't copy"), findsOneWidget);
    });

    testWidgets('a failed delete puts the note back and says so',
        (tester) async {
      useFakeDeps(notes: FakeNotesStore([note])..failWrites = true);
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.drag(find.text('stored note'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.textContaining("Couldn't delete"), findsOneWidget);
      expect(find.text('stored note'), findsOneWidget);
    });

    testWidgets('a failed undo offers Retry, which works', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.drag(find.text('stored note'), const Offset(-500, 0));
      await tester.pumpAndSettle();
      store.failWrites = true;
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      expect(find.textContaining("Couldn't undo"), findsOneWidget);
      store.failWrites = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('stored note'), findsOneWidget);
      expect(store.stored, [note]);
    });
  });

  testWidgets('About shows the app name and version', (tester) async {
    useFakeDeps();
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.byType(AboutDialog), findsOneWidget);
    expect(find.text('Octimemo'), findsOneWidget);
    expect(find.text(appVersion()), findsOneWidget);
  });

  testWidgets('search text sits where its hint did, centred in the bar',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));
    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.search));
    await tester.pumpAndSettle();
    final search = find.byType(TextField).last;
    final bar = tester.getRect(find.byType(ActionRowOrFilter));
    final hint = tester.getRect(find.text('Search notes…'));
    expect(hint.center.dy, moreOrLessEquals(bar.center.dy, epsilon: 1));

    await tester.enterText(search, 'stored');
    await tester.pumpAndSettle();
    final text = tester.getRect(
      find.descendant(of: search, matching: find.byType(EditableText)),
    );
    expect(text.center.dy, moreOrLessEquals(bar.center.dy, epsilon: 1));
  });

  testWidgets('a short fast flick left does not delete', (tester) async {
    final store = FakeNotesStore([note]);
    useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.fling(find.text('stored note'), const Offset(-80, 0), 3000);
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsOneWidget);
    expect(store.stored, hasLength(1));
    expect(find.text('Note deleted'), findsNothing);
  });

  testWidgets('a short fast flick right does not start editing',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.fling(find.text('stored note'), const Offset(80, 0), 3000);
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField).first);
    expect(field.controller!.text, isEmpty);
  });

  testWidgets('a fast flick released past the threshold still deletes',
      (tester) async {
    final store = FakeNotesStore([note]);
    useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.fling(find.text('stored note'), const Offset(-500, 0), 3000);
    await tester.pumpAndSettle();

    expect(find.text('stored note'), findsNothing);
    expect(store.stored, isEmpty);
  });

  testWidgets('crossing the threshold vibrates once', (tester) async {
    final haptics = <String?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'HapticFeedback.vibrate') {
          haptics.add(call.arguments as String?);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null),
    );
    useFakeDeps(notes: FakeNotesStore([note]));

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.drag(find.text('stored note'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(haptics, ['HapticFeedbackType.mediumImpact']);
  });

  testWidgets('a search shows the matching notes, not the first ones',
      (tester) async {
    useFakeDeps(
      notes: FakeNotesStore([
        const Note(id: 1, body: 'apple', dateCreated: 1, dateModified: 1),
        const Note(id: 2, body: 'banana', dateCreated: 2, dateModified: 2),
      ]),
    );

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.search));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'apple');
    await tester.pumpAndSettle();

    expect(find.text('banana'), findsNothing);
    expect(find.text('apple'), findsWidgets);
  });

  testWidgets('send is enabled only while the input has text', (tester) async {
    useFakeDeps();
    bool sendEnabled() =>
        tester
            .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.send))
            .onPressed !=
        null;

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    expect(sendEnabled(), isFalse);

    await tester.enterText(find.byType(TextField).first, 'x');
    await tester.pump();
    expect(sendEnabled(), isTrue);

    await tester.enterText(find.byType(TextField).first, '');
    await tester.pump();
    expect(sendEnabled(), isFalse);
  });

  testWidgets('send, cancel-edit and clear-search have labels', (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));
    final semantics = tester.ensureSemantics();

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    // Send keeps its label while disabled.
    expect(
      tester.getSemantics(find.byTooltip('Save note')),
      isSemantics(
        tooltip: 'Save note',
        hasEnabledState: true,
        isEnabled: false,
      ),
    );

    await tester.drag(find.text('stored note'), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.byTooltip('Cancel editing')),
      isSemantics(tooltip: 'Cancel editing'),
    );

    await tester.tap(find.widgetWithIcon(IconButton, Icons.search));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'stored');
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.byTooltip('Clear text')),
      isSemantics(tooltip: 'Clear text'),
    );
    semantics.dispose();
  });

  group('the date filter', () {
    // A note from before the old fixed 2024 start of the picker.
    final created = DateTime(2020, 3, 4, 15, 30).microsecondsSinceEpoch;
    final old = note.copyWith(dateCreated: created);
    const other =
        Note(id: 2, body: 'other note', dateCreated: 2, dateModified: 2);

    Future<void> pickOpeningDay(WidgetTester tester) async {
      await tester.tap(find.byTooltip('Filter by date'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
    }

    testWidgets("picks the newest note's day, even before 2024",
        (tester) async {
      useFakeDeps(notes: FakeNotesStore([old]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      expect(find.byType(InputChip), findsNothing);

      await pickOpeningDay(tester);
      expect(find.widgetWithText(InputChip, '2020-03-04'), findsOneWidget);
      expect(find.text('stored note'), findsOneWidget);
    });

    testWidgets('shows as a chip; the date button then clears it',
        (tester) async {
      useFakeDeps(notes: FakeNotesStore([old, other]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      expect(find.byTooltip('Filter by date'), findsOneWidget);

      await pickOpeningDay(tester);
      // The picker opened on the newest note's day: 2020, not 1970.
      expect(find.widgetWithText(InputChip, '2020-03-04'), findsOneWidget);
      expect(find.text('other note'), findsNothing);
      expect(find.byTooltip('Filter by date'), findsNothing);
      final dateButton = find.ancestor(
        of: find.byIcon(Icons.event_busy),
        matching: find.byTooltip('Clear date filter'),
      );
      expect(dateButton, findsOneWidget);

      await tester.tap(dateButton);
      await tester.pumpAndSettle();
      expect(find.byType(InputChip), findsNothing);
      expect(find.text('other note'), findsOneWidget);
    });

    testWidgets('the chip reopens the picker on its day; its x clears it',
        (tester) async {
      useFakeDeps(notes: FakeNotesStore([old]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await pickOpeningDay(tester);

      await tester.tap(find.text('2020-03-04'));
      await tester.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsOneWidget);
      expect(find.text('March 2020'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.descendant(
          of: find.byType(InputChip),
          matching: find.byTooltip('Clear date filter'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(InputChip), findsNothing);
    });
  });

  group('a note saved under a filter that hides it', () {
    Future<void> saveNew(WidgetTester tester) async {
      await tester.enterText(find.byType(TextField).first, 'brand new');
      await tester.pump();
      await tester.tap(find.widgetWithIcon(IconButton, Icons.send));
      await tester.pumpAndSettle();
      expect(find.text('Saved, hidden by the current filter'), findsOneWidget);
      expect(find.text('brand new'), findsNothing);
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('brand new'), findsOneWidget);
    }

    testWidgets('by search: Show closes the search', (tester) async {
      useFakeDeps(notes: FakeNotesStore([note]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithIcon(IconButton, Icons.search));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'stored');
      await tester.pumpAndSettle();

      await saveNew(tester);
      expect(find.text('stored note'), findsOneWidget);
    });

    testWidgets('by date: Show clears the date filter', (tester) async {
      // Deps.now (the new note's date) is not today, the picker's default.
      useFakeDeps(notes: FakeNotesStore([note]));
      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Filter by date'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      await saveNew(tester);
      expect(find.byType(InputChip), findsNothing);
    });
  });

  testWidgets('Enter on an empty input does nothing', (tester) async {
    final store = FakeNotesStore();
    useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.showKeyboard(find.byType(TextField).first);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();

    expect(store.stored, isEmpty);
    expect(find.byType(SnackBar), findsNothing);
  });

  group('more notes than the newest page', () {
    final many = [
      for (var i = 1; i <= OverviewController.newestPageSize + 1; i++)
        Note(id: i, body: 'note $i', dateCreated: i, dateModified: i),
    ];

    /// Types a search no note matches, so the list shows only the older
    /// notes row, without scrolling past the newest page. Pumps for a
    /// while instead of settling: the row's spinner never settles.
    Future<void> searchForNothing(WidgetTester tester) async {
      await tester.tap(find.widgetWithIcon(IconButton, Icons.search));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.enterText(find.byType(TextField).last, 'nothing matches');
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    testWidgets('says older notes are loading, not that none match',
        (tester) async {
      final store = FakeNotesStore(many);
      final release = Completer<void>();
      store.holdOlder = release.future;
      useFakeDeps(notes: store);

      await tester.pumpApp(overviewScreen());
      // The row's spinner never settles; pump instead.
      await tester.pump();
      await tester.pump();
      expect(find.text('note ${many.length}'), findsOneWidget);
      await searchForNothing(tester);
      expect(find.text('Loading older notes…'), findsOneWidget);
      expect(find.text('No matching notes'), findsNothing);

      release.complete();
      await tester.pumpAndSettle();
      expect(find.text('Loading older notes…'), findsNothing);
      expect(find.text('No matching notes'), findsOneWidget);
    });

    testWidgets('offers a retry when older notes fail to load', (tester) async {
      final store = FakeNotesStore(many)..failOlder = true;
      useFakeDeps(notes: store);

      await tester.pumpApp(overviewScreen());
      await tester.pumpAndSettle();
      await searchForNothing(tester);
      const failed = "Couldn't load older notes. Tap to retry.";
      expect(find.text(failed), findsOneWidget);

      store.failOlder = false;
      await tester.tap(find.text(failed));
      await tester.pumpAndSettle();
      expect(find.text(failed), findsNothing);
      expect(find.text('No matching notes'), findsOneWidget);
    });
  });

  testWidgets('the options sheet opens the settings', (tester) async {
    useFakeDeps();

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Theme'), findsOneWidget);
  });

  testWidgets('dates read in the chosen style', (tester) async {
    final created = DateTime(2026, 12, 10, 7, 5);
    final micros = created.microsecondsSinceEpoch;
    useFakeDeps(
      notes: FakeNotesStore([
        Note(id: micros, body: 'b', dateCreated: micros, dateModified: micros),
      ]),
      now: created.add(const Duration(hours: 2)),
    );

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    expect(find.text('2026-12-10 07:05'), findsOneWidget);

    await tester.pumpApp(
      overviewScreen(const Settings(dateStyle: DateStyle.relative)),
    );
    await tester.pumpAndSettle();
    expect(find.text('2 h ago'), findsOneWidget);
  });

  group('with the swipe directions swapped', () {
    const swapped = Settings(swipe: SwipeLayout.editTowardStart);

    testWidgets('swipe left edits', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);

      await tester.pumpApp(overviewScreen(swapped));
      await tester.pumpAndSettle();
      await tester.drag(find.text('stored note'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      final field = tester.widget<TextField>(find.byType(TextField).first);
      expect(field.controller!.text, 'stored note');
      expect(store.stored, [note]);
    });

    testWidgets('swipe right deletes', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);

      await tester.pumpApp(overviewScreen(swapped));
      await tester.pumpAndSettle();
      await tester.drag(find.text('stored note'), const Offset(500, 0));
      await tester.pumpAndSettle();

      expect(store.stored, isEmpty);
      expect(find.text('Note deleted'), findsOneWidget);
    });
  });

  group('asking before delete', () {
    const asking = Settings(confirmDelete: true);

    Future<void> swipeToDelete(WidgetTester tester) async {
      await tester.pumpApp(overviewScreen(asking));
      await tester.pumpAndSettle();
      await tester.drag(find.text('stored note'), const Offset(-500, 0));
      await tester.pumpAndSettle();
    }

    testWidgets('cancel keeps the note', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);

      await swipeToDelete(tester);
      expect(find.text('Delete this note?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('stored note'), findsOneWidget);
      expect(store.stored, [note]);
    });

    testWidgets('delete deletes', (tester) async {
      final store = FakeNotesStore([note]);
      useFakeDeps(notes: store);

      await swipeToDelete(tester);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.text('stored note'), findsNothing);
      expect(store.stored, isEmpty);
    });
  });

  testWidgets('Enter saves the note when set to', (tester) async {
    final store = FakeNotesStore();
    final deps = useFakeDeps(notes: store);

    await tester.pumpApp(overviewScreen(const Settings(enterSends: true)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hello');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();

    expect(store.stored, [Note.create(body: 'hello', now: deps.now())]);
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, isEmpty);
    expect(field.focusNode!.hasFocus, isTrue);
  });

  testWidgets('Enter starts a new line by default', (tester) async {
    useFakeDeps();

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.textInputAction, TextInputAction.newline);
    expect(field.keyboardType, TextInputType.multiline);
  });

  testWidgets('text size scales the notes on top of the phone setting',
      (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester
        .pumpApp(overviewScreen(const Settings(textSize: TextSize.largest)));
    await tester.pumpAndSettle();

    final scaler = MediaQuery.textScalerOf(
      tester.element(find.text('stored note')),
    );
    expect(scaler.scale(10), closeTo(26, 0.001));
  });

  testWidgets('a compact list puts the notes closer', (tester) async {
    useFakeDeps(notes: FakeNotesStore([note]));
    double height() => tester.getSize(find.byType(NoteCard)).height;

    await tester.pumpApp(overviewScreen());
    await tester.pumpAndSettle();
    final comfortable = height();
    await tester.pumpApp(overviewScreen(const Settings(compactList: true)));
    await tester.pumpAndSettle();

    expect(height(), comfortable - 14);
  });
}
