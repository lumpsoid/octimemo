import 'package:flutter/services.dart';

/// The app's version as the About dialog shows it: the pubspec `version`
/// name, which `flutter build` and `flutter run` pass in as the
/// `FLUTTER_BUILD_NAME` define, followed by the flavor unless it is
/// production, so a bug report says which build it came from.
String appVersion({
  String name = const String.fromEnvironment('FLUTTER_BUILD_NAME'),
  String? flavor = appFlavor,
}) =>
    flavor == null || flavor == 'production' ? name : '$name ($flavor)';
