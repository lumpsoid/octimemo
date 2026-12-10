import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/settings/settings.dart';

import '../../helpers/fakes.dart';
import '../../helpers/helpers.dart';

void main() {
  late FakeSettingsStore store;
  late SettingsController controller;

  Future<void> pumpPage(WidgetTester tester, [Settings? initial]) async {
    store = FakeSettingsStore();
    controller = SettingsController(
      store: store,
      initial: initial ?? const Settings(),
    );
    await tester.pumpApp(SettingsPage(settings: controller));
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
}
