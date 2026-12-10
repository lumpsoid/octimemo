import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/filter_pass.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';

Note _note(int id, String body) =>
    Note(id: id, body: body, dateCreated: id, dateModified: id);

/// [pass] stepped two notes at a time until done.
FilterPass _finish(FilterPass pass) {
  var next = pass;
  while (!next.isDone) {
    next = next.step(2);
  }
  return next;
}

/// The ids found so far, newest first.
List<int> _ids(FilterPass pass) => [
      for (var i = 0; i < pass.length; i++) pass.newest(i).id,
    ];

void main() {
  final all = [
    _note(1, 'buy milk'),
    _note(2, 'buy bread'),
    _note(3, 'call mom'),
    _note(4, 'buy eggs'),
    _note(5, 'read book'),
  ].lock;
  const none = NoteFilters();
  final buy = none.withQuery('buy');

  test('empty filters show every note, newest first, done at once', () {
    final pass = FilterPass.start(all, none);
    expect(pass.isDone, isTrue);
    expect(_ids(pass), [5, 4, 3, 2, 1]);
  });

  test('a pass finds matches newest first, a step at a time', () {
    final first = FilterPass.start(all, buy).step(2);
    expect(first.isDone, isFalse);
    expect(_ids(first), [4]);

    final done = _finish(first);
    expect(done.isDone, isTrue);
    expect(_ids(done), [4, 2, 1]);
    expect(done.step(2), same(done));
  });

  test('a step stops early once enough says so', () {
    var asked = 0;
    final pass = FilterPass.start(all, buy).step(
      5,
      checkEvery: 2,
      enough: () => ++asked == 2,
    );
    // Stopped after two chunks of two: notes 5..2 checked, 1 left.
    expect(asked, 2);
    expect(pass.isDone, isFalse);
    expect(_ids(pass), [4, 2]);
    expect(_ids(pass.step(5)), [4, 2, 1]);
  });

  test('a pass with no matches ends done and empty', () {
    final done = _finish(FilterPass.start(all, none.withQuery('zzz')));
    expect(done.isDone, isTrue);
    expect(done.length, 0);
  });

  test('the same notes and filters continue the previous pass', () {
    final partial = FilterPass.start(all, buy).step(2);
    expect(FilterPass.start(all, buy, previous: partial), same(partial));
  });

  test('a narrowing query reads only the previous matches', () {
    final hidden = _CountingNote(3, 'call mom');
    final notes = [_note(1, 'buy milk'), _note(2, 'buy bread'), hidden].lock;
    final previous = _finish(FilterPass.start(notes, buy));
    hidden.reads.value = 0;

    final narrowed = _finish(
      FilterPass.start(notes, none.withQuery('buy m'), previous: previous),
    );
    expect(_ids(narrowed), [1]);
    expect(hidden.reads.value, 0);
  });

  test('narrowing an unfinished pass scans all notes', () {
    // Narrowing the partial result would find only [4].
    final partial = FilterPass.start(all, none.withQuery('bu')).step(2);
    expect(_ids(partial), [4]);
    final narrowed = _finish(FilterPass.start(all, buy, previous: partial));
    expect(_ids(narrowed), [4, 2, 1]);
  });

  test('a widening query or new notes scan all notes again', () {
    final previous = _finish(FilterPass.start(all, none.withQuery('buy m')));
    expect(
      _ids(_finish(FilterPass.start(all, buy, previous: previous))),
      [4, 2, 1],
    );
    final more = all.add(_note(6, 'buy more milk'));
    expect(
      _ids(
        _finish(
          FilterPass.start(more, none.withQuery('buy m'), previous: previous),
        ),
      ),
      [6, 1],
    );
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
