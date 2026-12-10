import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';
import 'package:octimemo/notes_overview/models/visible_notes.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

void main() {
  final all = [
    _note(1, 'buy milk'),
    _note(2, 'buy bread'),
    _note(3, 'call mom'),
  ].lock;
  const none = NoteFilters();

  List<int> ids(VisibleNotes visible) => [
        for (final note in visible.notes) note.id,
      ];

  test('of filters all notes', () {
    expect(ids(VisibleNotes.of(all, none.withQuery('buy'))), [1, 2]);
    expect(VisibleNotes.of(all, none).notes, all);
  });

  test('unchanged notes and filters return the same result', () {
    final visible = VisibleNotes.of(all, none.withQuery('buy'));
    expect(visible.update(all, none.withQuery('buy')), same(visible));
  });

  test('a narrowing query reads only the shown notes', () {
    final hidden = _CountingNote(3, 'call mom');
    final notes = [_note(1, 'buy milk'), _note(2, 'buy bread'), hidden].lock;
    final visible = VisibleNotes.of(notes, none.withQuery('buy'));
    hidden.reads.value = 0;

    expect(ids(visible.update(notes, none.withQuery('buy m'))), [1]);
    expect(hidden.reads.value, 0);
  });

  test('a widening query filters all notes again', () {
    final visible = VisibleNotes.of(all, none.withQuery('buy m'));
    expect(ids(visible.update(all, none.withQuery('buy'))), [1, 2]);
    expect(ids(visible.update(all, none.withQuery('mom'))), [3]);
    expect(visible.update(all, none).notes, all);
  });

  test('new notes are filtered in full, even when the query narrows', () {
    final visible = VisibleNotes.of(all, none.withQuery('buy'));
    final more = all.add(_note(4, 'buy more milk'));
    expect(ids(visible.update(more, none.withQuery('buy m'))), [1, 4]);
  });
}

/// A note that counts how often a filter reads its body.
class _CountingNote extends Note {
  _CountingNote(int id, String body)
      : super(id: id, body: body, dateCreated: id, dateModified: id);

  final reads = _Count();

  @override
  String get body {
    reads.value++;
    return super.body;
  }
}

class _Count {
  int value = 0;
}
