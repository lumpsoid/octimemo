import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/app/app.dart';

void main() {
  test('the version name is the pubspec version', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version =
        RegExp(r'^version: (\S+)', multiLine: true).firstMatch(pubspec)![1]!;
    expect(
      appVersion(flavor: 'production'),
      version.split('+').first,
    );
  });

  test('names the flavor unless it is production', () {
    expect(appVersion(name: '1.2.3', flavor: 'production'), '1.2.3');
    expect(
      appVersion(name: '1.2.3', flavor: 'development'),
      '1.2.3 (development)',
    );
  });
}
