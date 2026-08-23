import '../model/expense_entity.dart';
import '../model/expense_summary.dart';

abstract class ExpenseRepository {
  Stream<List<ExpenseEntity>> watchAllExpenses();
  Stream<List<ExpenseEntity>> watchExpensesByMonth(DateTime month);
  Stream<double> watchTotalSpentByMonth(DateTime month);
  Stream<List<ExpenseSummaryGroup>> watchExpensesGroupedByConcept(DateTime month);

  Future<void> addExpense({
    required double amount,
    required String concept,
    String? note,
    required DateTime date,
  });

  Future<void> deleteExpense(String id);
}
