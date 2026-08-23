import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/concepts_table.dart';

part 'concept_dao.g.dart';

@DriftAccessor(tables: [ConceptsTable])
class ConceptDao extends DatabaseAccessor<AppDatabase> with _$ConceptDaoMixin {
  ConceptDao(super.db);

  Stream<List<ConceptTableData>> watchTopConcepts({int limit = 8}) {
    return (select(conceptsTable)
          ..orderBy([
            (t) => OrderingTerm(expression: t.usageCount, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.lastUsedAt, mode: OrderingMode.desc),
          ])
          ..limit(limit))
        .watch();
  }

  Future<List<ConceptTableData>> searchConcepts(String query) {
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) {
      return (select(conceptsTable)
            ..orderBy([
              (t) => OrderingTerm(expression: t.usageCount, mode: OrderingMode.desc),
            ])
            ..limit(8))
          .get();
    }

    return (select(conceptsTable)
          ..where((t) => t.normalizedName.contains(cleanQuery) | t.displayName.contains(query))
          ..orderBy([
            (t) => OrderingTerm(expression: t.usageCount, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.lastUsedAt, mode: OrderingMode.desc),
          ])
          ..limit(10))
        .get();
  }
}
