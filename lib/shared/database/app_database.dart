import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables/expenses_table.dart';
import 'tables/concepts_table.dart';
import 'daos/expense_dao.dart';
import 'daos/concept_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [ExpensesTable, ConceptsTable],
  daos: [ExpenseDao, ConceptDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'gastos_db');
  }
}
