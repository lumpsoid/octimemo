import 'package:flutter/material.dart';

class NotesTheme {
  const NotesTheme();

  static ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF9E6C00),
  );

  static IconThemeData iconThemeData = IconThemeData(
    size: 28,
    color: colorScheme.onSurfaceVariant,
  );

  static ThemeData get light {
    final theme = ThemeData(
      colorScheme: colorScheme,
      iconTheme: iconThemeData,
    );

    return theme;
  }

  static ThemeData get dark {
    final theme = ThemeData(
      colorScheme: _darkScheme,
      iconTheme: iconThemeData,
    );

    return theme;
  }

  /// [dark] on a pure black background, for OLED screens.
  static ThemeData get black {
    return ThemeData(
      colorScheme: _darkScheme.copyWith(
        surface: Colors.black,
        surfaceContainerLowest: Colors.black,
        surfaceContainerLow: const Color(0xFF0B0B0B),
      ),
      iconTheme: iconThemeData,
    );
  }

  static final _darkScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF9E6C00),
    brightness: Brightness.dark,
  );
}
