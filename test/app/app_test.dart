import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/app/app.dart';
import 'package:octimemo/settings/settings.dart';
import 'package:octimemo/theme/theme.dart';

import '../helpers/fakes.dart';

void main() {
  Color background(WidgetTester tester) => Theme.of(
        tester.element(find.byType(Scaffold).first),
      ).scaffoldBackgroundColor;

  testWidgets('the black theme has a pure black background', (tester) async {
    useFakeDeps();

    await tester.pumpWidget(
      const App(settings: Settings(theme: ThemeChoice.black)),
    );
    await tester.pumpAndSettle();

    expect(background(tester), Colors.black);
  });

  testWidgets('the light theme applies whatever the system says',
      (tester) async {
    useFakeDeps();
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(
      const App(settings: Settings(theme: ThemeChoice.light)),
    );
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
      Brightness.light,
    );
    expect(background(tester), isNot(Colors.black));
  });

  testWidgets('the chosen language wins over the system one', (tester) async {
    useFakeDeps();

    await tester
        .pumpWidget(const App(settings: Settings(language: Locale('de'))));
    await tester.pumpAndSettle();

    expect(find.text('Keine Notizen'), findsOneWidget);
  });

  testWidgets(
    'a theme picked under an app bar recolours the navigation bar, '
    'and it stays after going back',
    (tester) async {
      final store = FakeSettingsStore();
      useFakeDeps(settings: store);
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      Color? navigationBar() =>
          SystemChrome.latestStyle?.systemNavigationBarColor;

      await tester.pumpWidget(const App(settings: Settings()));
      await tester.pumpAndSettle();
      expect(
        navigationBar(),
        NotesTheme.light.colorScheme.surfaceContainerLow,
      );

      await tester.tap(find.widgetWithIcon(IconButton, Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Theme'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Black'));
      await tester.pumpAndSettle();

      final black = NotesTheme.black.colorScheme.surfaceContainerLow;
      expect(navigationBar(), black);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(navigationBar(), black);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );
}
