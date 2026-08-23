import 'package:drift/drift.dart';

@DataClassName('ConceptTableData')
class ConceptsTable extends Table {
  @override
  String get tableName => 'concepts_frequency';

  TextColumn get normalizedName => text()();
  TextColumn get displayName => text()();
  IntColumn get usageCount => integer().withDefault(const Constant(1))();
  DateTimeColumn get lastUsedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {normalizedName};
}
