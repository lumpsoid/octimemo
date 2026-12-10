import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/settings/settings.dart';

import '../../helpers/fakes.dart';

void main() {
  group('load', () {
    test('parses what the store holds', () async {
      final store = FakeSettingsStore({'theme': 'dark'});
      expect(
        await SettingsController.load(store),
        const Settings(theme: ThemeChoice.dark),
      );
    });

    test('gives the defaults when the store fails', () async {
      final store = FakeSettingsStore({'theme': 'dark'})..failLoad = true;
      expect(await SettingsController.load(store), const Settings());
    });
  });

  group('change', () {
    test('saves, then shows the new settings', () async {
      final store = FakeSettingsStore();
      final controller =
          SettingsController(store: store, initial: const Settings());

      final outcome =
          await controller.change((s) => s.withTheme(ThemeChoice.light));

      expect(outcome, isA<SettingsSaved>());
      expect(controller.state.value.theme, ThemeChoice.light);
      expect(store.stored['theme'], 'light');
    });

    test('a failed save leaves the settings as they were', () async {
      final store = FakeSettingsStore()..failSave = true;
      final controller =
          SettingsController(store: store, initial: const Settings());

      final outcome =
          await controller.change((s) => s.withTheme(ThemeChoice.light));

      expect(outcome, isA<SettingsSaveFailed>());
      expect(controller.state.value, const Settings());
    });

    test('shows nothing until the save lands', () async {
      final hold = Completer<void>();
      final store = FakeSettingsStore()..holdSave = hold.future;
      final controller =
          SettingsController(store: store, initial: const Settings());

      final pending = controller.change((s) => s.withTheme(ThemeChoice.dark));
      await pumpEventQueue();
      expect(controller.state.value.theme, ThemeChoice.system);

      hold.complete();
      await pending;
      expect(controller.state.value.theme, ThemeChoice.dark);
    });

    test('each change applies to what the previous one left', () async {
      final hold = Completer<void>();
      final store = FakeSettingsStore()..holdSave = hold.future;
      final controller =
          SettingsController(store: store, initial: const Settings());
      final seen = <ThemeChoice>[];

      final first = controller.change((s) {
        seen.add(s.theme);
        return s.withTheme(ThemeChoice.dark);
      });
      final second = controller.change((s) {
        seen.add(s.theme);
        return s.withTheme(ThemeChoice.black);
      });
      hold.complete();
      await Future.wait([first, second]);

      expect(seen, [ThemeChoice.system, ThemeChoice.dark]);
      expect(controller.state.value.theme, ThemeChoice.black);
    });

    test('a save finishing after dispose is ignored', () async {
      final hold = Completer<void>();
      final store = FakeSettingsStore()..holdSave = hold.future;
      final controller =
          SettingsController(store: store, initial: const Settings());

      final pending = controller.change((s) => s.withTheme(ThemeChoice.dark));
      controller.dispose();
      hold.complete();

      expect(await pending, isA<SettingsSaved>());
    });
  });
}
