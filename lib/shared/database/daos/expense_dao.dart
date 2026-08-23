import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/expenses_table.dart';
import '../tables/concepts_table.dart';
import 'expense_group_summary.dart';

part 'expense_dao.g.dart';

@DriftAccessor(tables: [ExpensesTable, ConceptsTable])
class ExpenseDao extends DatabaseAccessor<AppDatabase> with _$ExpenseDaoMixin {
  ExpenseDao(super.db);

  Stream<List<ExpenseTableData>> watchAllExpenses() {
    return (select(expensesTable)
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
          ]))
        .watch();
  }

  Stream<List<ExpenseTableData>> watchExpensesByMonth(DateTime month) {
    final startOfMonth = DateTime(month.year, month.month, 1);
    final endOfMonth = DateTime(month.year, month.month + 1, 1).subtract(const Duration(microseconds: 1));

    return (select(expensesTable)
          ..where((t) => t.date.isBetweenValues(startOfMonth, endOfMonth))
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
          ]))
        .watch();
  }

  Stream<double> watchTotalSpentByMonth(DateTime month) {
    final startOfMonth = DateTime(month.year, month.month, 1);
    final endOfMonth = DateTime(month.year, month.month + 1, 1).subtract(const Duration(microseconds: 1));

    final totalAmount = expensesTable.amount.sum();
    final query = selectOnly(expensesTable)
      ..addColumns([totalAmount])
      ..where(expensesTable.date.isBetweenValues(startOfMonth, endOfMonth));

    return query.watchSingleOrNull().map((row) => row?.read(totalAmount) ?? 0.0);
  }

  Stream<List<ExpenseGroupSummary>> watchExpensesGroupedByConcept(DateTime month) {
    final startOfMonth = DateTime(month.year, month.month, 1);
    final endOfMonth = DateTime(month.year, month.month + 1, 1).subtract(const Duration(microseconds: 1));

    final totalSum = expensesTable.amount.sum();
    final expenseCount = expensesTable.id.count();

    final query = selectOnly(expensesTable)
      ..addColumns([
        expensesTable.conceptNormalized,
        expensesTable.concept,
        totalSum,
        expenseCount,
      ])
      ..where(expensesTable.date.isBetweenValues(startOfMonth, endOfMonth))
      ..groupBy([expensesTable.conceptNormalized])
      ..orderBy([
        OrderingTerm(expression: totalSum, mode: OrderingMode.desc)
      ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return ExpenseGroupSummary(
          conceptNormalized: row.read(expensesTable.conceptNormalized)!,
          displayName: row.read(expensesTable.concept)!,
          totalAmount: row.read(totalSum) ?? 0.0,
          count: row.read(expenseCount) ?? 0,
        );
      }).toList();
    });
  }

  Future<void> insertExpense(ExpensesTableCompanion expense) async {
    return transaction(() async {
      await into(expensesTable).insert(expense);

      final normalized = expense.conceptNormalized.value;
      final display = expense.concept.value;
      final expenseDate = expense.date.value;

      final existingConcept = await (select(conceptsTable)
            ..where((t) => t.normalizedName.equals(normalized)))
          .getSingleOrNull();

      if (existingConcept == null) {
        await into(conceptsTable).insert(
          ConceptsTableCompanion.insert(
            normalizedName: normalized,
            displayName: display,
            usageCount: const Value(1),
            lastUsedAt: expenseDate,
          ),
        );
      } else {
        await (update(conceptsTable)
              ..where((t) => t.normalizedName.equals(normalized)))
            .write(
          ConceptsTableCompanion(
            displayName: Value(display),
            usageCount: Value(existingConcept.usageCount + 1),
            lastUsedAt: Value(expenseDate),
          ),
        );
      }
    });
  }

  Future<int> deleteExpense(String id) {
    return (delete(expensesTable)..where((t) => t.id.equals(id))).go();
  }
}
