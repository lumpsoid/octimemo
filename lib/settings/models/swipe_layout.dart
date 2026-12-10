import 'package:flutter/widgets.dart';

/// Which way a note is swiped to edit it; the other way deletes it. Stored
/// by [name]: renaming a value resets it to the default for whoever had it
/// set.
enum SwipeLayout {
  /// Toward the end of the line edits: right in left-to-right languages.
  editTowardEnd,

  /// Toward the start of the line edits: left in left-to-right languages.
  editTowardStart;

  /// The stored [name] as a layout; anything unknown is [editTowardEnd].
  static SwipeLayout parse(String? name) =>
      values.asNameMap()[name] ?? editTowardEnd;

  DismissDirection get edit => switch (this) {
        editTowardEnd => DismissDirection.startToEnd,
        editTowardStart => DismissDirection.endToStart,
      };

  DismissDirection get delete => switch (this) {
        editTowardEnd => DismissDirection.endToStart,
        editTowardStart => DismissDirection.startToEnd,
      };
}
