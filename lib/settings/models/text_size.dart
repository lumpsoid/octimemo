import 'package:flutter/widgets.dart';

/// How large the notes and the input read, on top of the phone's own text
/// size. Stored by [name]: renaming a value resets it to the default for
/// whoever had it set.
enum TextSize {
  small(0.9),
  normal(1),
  large(1.15),
  largest(1.3);

  const TextSize(this.factor);

  /// How much larger than the phone's text size.
  final double factor;

  /// The stored [name] as a size; anything unknown is [normal].
  static TextSize parse(String? name) => values.asNameMap()[name] ?? normal;

  /// The phone's [system] scaling with this size on top. Linear at the
  /// body text size: close enough for the few sizes a note uses.
  TextScaler scale(TextScaler system) {
    if (this == normal) return system;
    const body = 16.0;
    return TextScaler.linear(system.scale(body) / body * factor);
  }
}
