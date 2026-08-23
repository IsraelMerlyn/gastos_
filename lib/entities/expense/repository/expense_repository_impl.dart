import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/database/app_database.dart';
import '../../../shared/database/daos/expense_dao.dart';
import '../model/expense_entity.dart';
import '../model/expense_summary.dart';
import 'expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseDao _expenseDao;
  final _uuid = const Uuid();

  ExpenseRepositoryImpl(this._expenseDao);

  @override
  Stream<List<ExpenseEntity>> watchAllExpenses() {
    return _expenseDao.watchAllExpenses().map((dataList) => dataList.map(_mapToEntity).toList());
  }

  @override
  Stream<List<ExpenseEntity>> watchExpensesByMonth(DateTime month) {
    return _expenseDao.watchExpensesByMonth(month).map((dataList) => dataList.map(_mapToEntity).toList());
  }

  @override
  Stream<double> watchTotalSpentByMonth(DateTime month) {
    return _expenseDao.watchTotalSpentByMonth(month);
  }

  @override
  Stream<List<ExpenseSummaryGroup>> watchExpensesGroupedByConcept(DateTime month) {
    return _expenseDao.watchExpensesGroupedByConcept(month).map((groupList) {
      return groupList.map((g) {
        return ExpenseSummaryGroup(
          conceptNormalized: g.conceptNormalized,
          displayName: g.displayName,
          totalAmount: g.totalAmount,
          count: g.count,
        );
      }).toList();
    });
  }

  @override
  Future<void> addExpense({
    required double amount,
    required String concept,
    String? note,
    required DateTime date,
  }) async {
    final id = _uuid.v4();
    final normalized = ExpenseEntity.normalizeConcept(concept);
    final companion = ExpensesTableCompanion.insert(
      id: id,
      amount: amount,
      concept: concept.trim(),
      conceptNormalized: normalized,
      note: Value(note?.trim()),
      date: date,
      createdAt: Value(DateTime.now()),
    );

    await _expenseDao.insertExpense(companion);
  }

  @override
  Future<void> deleteExpense(String id) async {
    await _expenseDao.deleteExpense(id);
  }

  ExpenseEntity _mapToEntity(ExpenseTableData data) {
    return ExpenseEntity(
      id: data.id,
      amount: data.amount,
      concept: data.concept,
      conceptNormalized: data.conceptNormalized,
      note: data.note,
      date: data.date,
      createdAt: data.createdAt,
    );
  }
}
