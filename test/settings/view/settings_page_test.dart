import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/settings/settings.dart';

import '../../helpers/fakes.dart';
import '../../helpers/helpers.dart';

void main() {
  late FakeSettingsStore store;
  late SettingsController controller;

  Future<void> pumpPage(WidgetTester tester, [Settings? initial]) async {
    // Tall enough to show every setting without scrolling.
    tester.view
      ..physicalSize = const Size(800, 2000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    store = FakeSettingsStore();
    controller = SettingsController(
      store: store,
      initial: initial ?? const Settings(),
    );
    await tester.pumpApp(
      SettingsPage(settings: controller, now: () => DateTime(2026, 12, 10, 9)),
    );
  }

  /// Opens the setting titled [title] and picks [option].
  Future<void> pick(WidgetTester tester, String title, String option) async {
    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
    await tester.tap(find.text(option).last);
    await tester.pumpAndSettle();
  }

  testWidgets('picking a theme saves it and shows it', (tester) async {
    await pumpPage(tester);

    await pick(tester, 'Theme', 'Black');

    expect(controller.state.value.theme, ThemeChoice.black);
    expect(store.stored['theme'], 'black');
    expect(find.text('Black'), findsOneWidget);
  });

  testWidgets('a failed save says so and keeps the setting', (tester) async {
    await pumpPage(tester);
    store.failSave = true;

    await pick(tester, 'Theme', 'Dark');

    expect(controller.state.value.theme, ThemeChoice.system);
    expect(find.text("Couldn't save the setting"), findsOneWidget);
  });

  testWidgets('languages are listed by their own names', (tester) async {
    await pumpPage(tester);

    await pick(tester, 'Language', 'Deutsch');

    expect(controller.state.value.language, const Locale('de'));
    expect(store.stored['language'], 'de');
  });

  testWidgets('date formats show an example of each', (tester) async {
    await pumpPage(tester);

    await pick(tester, 'Date format', 'Relative · 5 min ago');

    expect(controller.state.value.dateStyle, DateStyle.relative);
    expect(store.stored['date_style'], 'relative');
  });

  testWidgets('swipe directions and asking before delete', (tester) async {
    await pumpPage(tester);

    await pick(tester, 'Swipe actions', 'Swipe left to edit, right to delete');
    await tester.tap(find.text('Ask before deleting'));
    await tester.pumpAndSettle();

    expect(
      controller.state.value,
      const Settings(swipe: SwipeLayout.editTowardStart, confirmDelete: true),
    );
    expect(store.stored['confirm_delete'], 'true');
  });

  testWidgets('the Enter key switch', (tester) async {
    await pumpPage(tester);

    await tester.tap(find.text('Enter key saves the note'));
    await tester.pumpAndSettle();

    expect(controller.state.value.enterSends, isTrue);
    expect(store.stored['enter_sends'], 'true');
  });

  testWidgets('text size and the compact list', (tester) async {
    await pumpPage(tester);

    await pick(tester, 'Text size', 'Large');
    await tester.tap(find.text('Compact list'));
    await tester.pumpAndSettle();

    expect(
      controller.state.value,
      const Settings(textSize: TextSize.large, compactList: true),
    );
  });

  testWidgets('the system language can be picked back', (tester) async {
    await pumpPage(tester, const Settings(language: Locale('de')));

    await pick(tester, 'Language', 'System default');

    expect(controller.state.value.language, isNull);
    expect(store.stored['language'], 'system');
  });

  testWidgets('closing the dialog without a pick changes nothing',
      (tester) async {
    await pumpPage(tester, const Settings(language: Locale('de')));

    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();

    expect(controller.state.value.language, const Locale('de'));
    expect(store.stored, isEmpty);
  });
}
