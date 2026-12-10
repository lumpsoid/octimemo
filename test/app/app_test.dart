import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/app/app.dart';
import 'package:octimemo/settings/settings.dart';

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
}
