import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SystemUiService {
  /// The system bars' style for [theme]: a transparent status bar and a
  /// navigation bar the colour of the app's bottom bar, icons readable on
  /// both.
  ///
  /// Put it in an `AnnotatedRegion` at the root rather than calling
  /// `SystemChrome` with it: after every frame Flutter re-sends the style
  /// it finds annotated at the top and bottom of the screen, so a page
  /// with an `AppBar` (which annotates only the status bar) would keep a
  /// one-off call from ever reaching the navigation bar. Only Android
  /// reads the navigation bar fields, and Android 15+ draws edge to edge
  /// and ignores its colour.
  static SystemUiOverlayStyle styleFor(ThemeData theme) {
    final icons = theme.brightness == Brightness.light
        ? Brightness.dark
        : Brightness.light;
    return SystemUiOverlayStyle(
      systemNavigationBarColor: theme.colorScheme.surfaceContainerLow,
      statusBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: icons,
      statusBarIconBrightness: icons,
      // iOS names the bar's background brightness, not its icons'.
      statusBarBrightness: theme.brightness,
    );
  }
}
