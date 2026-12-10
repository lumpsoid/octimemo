import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/models/note_filter.dart';
import 'package:octimemo/notes_overview/models/note_filters.dart';

Note _note(int id, String body, DateTime created) => Note(
      id: id,
      body: body,
      dateCreated: created.microsecondsSinceEpoch,
      dateModified: created.microsecondsSinceEpoch,
    );

void main() {
  final morning = DateTime(2026, 3, 14, 8, 30);
  final evening = DateTime(2026, 3, 14, 22, 10);
  final nextDay = DateTime(2026, 3, 15, 0, 5);

  group('QueryFilter', () {
    test('matches body case-insensitively', () {
      final filter = QueryFilter('MiLk');
      expect(filter.apply(_note(1, 'buy milk', morning)), isTrue);
      expect(filter.apply(_note(2, 'buy bread', morning)), isFalse);
    });

    test('matches non-ASCII text and regex characters literally', () {
      bool matches(String query, String body) =>
          QueryFilter(query).apply(_note(1, body, morning));
      expect(matches('ВСТР', 'Встреча завтра'), isTrue);
      expect(matches('ё', 'Ёлка'), isTrue);
      expect(matches('a.c', 'abc'), isFalse);
      expect(matches('(1+1)*', 'x (1+1)* y'), isTrue);
    });

    test('narrows a query it contains, ignoring case', () {
      expect(QueryFilter('Milk').narrows(QueryFilter('mil')), isTrue);
      expect(QueryFilter('buy milk').narrows(QueryFilter('MILK')), isTrue);
      expect(QueryFilter('mil').narrows(QueryFilter('milk')), isFalse);
      expect(QueryFilter('milo').narrows(QueryFilter('milk')), isFalse);
    });

    test('empty query matches everything', () {
      expect(QueryFilter('').apply(_note(1, 'x', morning)), isTrue);
    });
  });

  group('DateFilter', () {
    test('matches notes created on the same calendar day', () {
      final filter = DateFilter(evening);
      expect(filter.apply(_note(1, 'a', morning)), isTrue);
      expect(filter.apply(_note(2, 'b', nextDay)), isFalse);
    });

    test('includes midnight and excludes the next midnight', () {
      final filter = DateFilter(evening);
      expect(filter.apply(_note(1, 'a', DateTime(2026, 3, 14))), isTrue);
      expect(filter.apply(_note(2, 'b', DateTime(2026, 3, 15))), isFalse);
      expect(
        filter.apply(_note(3, 'c', DateTime(2026, 3, 13, 23, 59, 59))),
        isFalse,
      );
    });

    test('filters on the same day are equal regardless of time', () {
      expect(DateFilter(morning), DateFilter(evening));
      expect(DateFilter(morning).hashCode, DateFilter(evening).hashCode);
      expect(DateFilter(morning), isNot(DateFilter(nextDay)));
    });
  });

  group('NoteFilters', () {
    final notes = [
      _note(1, 'buy milk', morning),
      _note(2, 'buy bread', nextDay),
      _note(3, 'call mom', morning),
    ].lock;

    test('empty returns all notes', () {
      expect(const NoteFilters().isEmpty, isTrue);
      expect(const NoteFilters().apply(notes), notes);
    });

    test('combines query and date with AND', () {
      final filters = const NoteFilters().withQuery('buy').withDate(morning);
      expect(filters.apply(notes).map((n) => n.id), [1]);
    });

    test('a new query replaces the old one', () {
      final filters = const NoteFilters().withQuery('milk').withQuery('mom');
      expect(filters.apply(notes).map((n) => n.id), [3]);
    });

    test('an empty query removes the query filter', () {
      final filters = const NoteFilters().withQuery('milk').withQuery('');
      expect(filters, const NoteFilters());
      expect(filters.isEmpty, isTrue);
    });

    group('narrows', () {
      const none = NoteFilters();
      final milk = none.withQuery('milk');

      test('a longer query narrows a shorter one', () {
        expect(none.withQuery('milk').narrows(none.withQuery('mi')), isTrue);
      });

      test('any filter narrows no filter', () {
        expect(milk.narrows(none), isTrue);
        expect(none.withDate(morning).narrows(none), isTrue);
      });

      test('adding a date to the same query narrows it', () {
        expect(milk.withDate(morning).narrows(milk), isTrue);
      });

      test('a shorter, removed or different query widens', () {
        expect(none.withQuery('mi').narrows(milk), isFalse);
        expect(none.narrows(milk), isFalse);
        expect(none.withQuery('mom').narrows(milk), isFalse);
      });

      test('a removed or changed date widens', () {
        final dated = milk.withDate(morning);
        expect(milk.narrows(dated), isFalse);
        expect(milk.withDate(nextDay).narrows(dated), isFalse);
      });
    });

    test('withoutDate keeps the query', () {
      final filters =
          const NoteFilters().withQuery('buy').withDate(morning).withoutDate();
      expect(filters.apply(notes).map((n) => n.id), [1, 2]);
    });
  });
}
