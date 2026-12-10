import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_repository/notes_repository.dart';
import 'package:octimemo/notes_overview/models/note_filter.dart';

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
      const filter = QueryFilter('MiLk');
      expect(filter.apply(_note(1, 'buy milk', morning)), isTrue);
      expect(filter.apply(_note(2, 'buy bread', morning)), isFalse);
    });

    test('empty query matches everything', () {
      expect(const QueryFilter('').apply(_note(1, 'x', morning)), isTrue);
    });
  });

  group('DateFilter', () {
    test('matches notes created on the same calendar day', () {
      final filter = DateFilter(evening);
      expect(filter.apply(_note(1, 'a', morning)), isTrue);
      expect(filter.apply(_note(2, 'b', nextDay)), isFalse);
    });

    test('filters on the same day are equal regardless of time', () {
      expect(DateFilter(morning), DateFilter(evening));
      expect(DateFilter(morning).hashCode, DateFilter(evening).hashCode);
      expect(DateFilter(morning), isNot(DateFilter(nextDay)));
    });
  });

  group('FilterManager', () {
    final notes = [
      _note(1, 'buy milk', morning),
      _note(2, 'buy bread', nextDay),
      _note(3, 'call mom', morning),
    ].lock;

    test('returns all notes when no filter is set', () {
      expect(FilterManager(const IMap.empty()).applyFilters(notes), notes);
    });

    test('combines filters with AND', () {
      final manager = FilterManager(const IMap.empty())
        ..setFilter(const QueryFilter('buy'))
        ..setFilter(DateFilter(morning));
      expect(manager.applyFilters(notes).map((n) => n.id), [1]);
    });

    test('setting a filter of the same type replaces it', () {
      final manager = FilterManager(const IMap.empty())
        ..setFilter(const QueryFilter('milk'))
        ..setFilter(const QueryFilter('mom'));
      expect(manager.applyFilters(notes).map((n) => n.id), [3]);
    });

    test('removeFilter and clearFilters drop filters', () {
      final manager = FilterManager(const IMap.empty())
        ..setFilter(const QueryFilter('milk'))
        ..setFilter(DateFilter(morning))
        ..removeFilter(QueryFilter);
      expect(manager.applyFilters(notes).map((n) => n.id), [1, 3]);

      manager.clearFilters();
      expect(manager.applyFilters(notes), notes);
    });
  });
}
