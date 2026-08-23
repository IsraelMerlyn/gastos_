import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gastos_/shared/database/app_database.dart';
import 'package:gastos_/entities/expense/repository/expense_repository_impl.dart';
import 'package:gastos_/entities/concept/repository/concept_repository_impl.dart';

void main() {
  late AppDatabase database;
  late ExpenseRepositoryImpl expenseRepository;
  late ConceptRepositoryImpl conceptRepository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    expenseRepository = ExpenseRepositoryImpl(database.expenseDao);
    conceptRepository = ConceptRepositoryImpl(database.conceptDao);
  });

  tearDown(() async {
    await database.close();
  });

  test('Validar insercion de gasto y actualizacion atomica en concepts_frequency', () async {
    final now = DateTime.now();

    await expenseRepository.addExpense(
      amount: 150.0,
      concept: 'Neto',
      date: now,
      note: 'Compra de despensa',
    );

    final expenses = await expenseRepository.watchAllExpenses().first;
    expect(expenses.length, 1);
    expect(expenses.first.concept, 'Neto');
    expect(expenses.first.conceptNormalized, 'neto');
    expect(expenses.first.amount, 150.0);

    final concepts = await conceptRepository.watchTopConcepts().first;
    expect(concepts.length, 1);
    expect(concepts.first.normalizedName, 'neto');
    expect(concepts.first.displayName, 'Neto');
    expect(concepts.first.usageCount, 1);
  });

  test('Validar calculo de watchExpensesGroupedByConcept para sumar correctamente multiples compras', () async {
    final now = DateTime.now();

    await expenseRepository.addExpense(
      amount: 100.0,
      concept: 'Neto',
      date: now,
    );

    await expenseRepository.addExpense(
      amount: 50.5,
      concept: 'neto', // diferente caja, misma normalizacion
      date: now,
    );

    await expenseRepository.addExpense(
      amount: 200.0,
      concept: 'Oxxo',
      date: now,
    );

    final groups = await expenseRepository.watchExpensesGroupedByConcept(now).first;
    expect(groups.length, 2);

    final netoGroup = groups.firstWhere((g) => g.conceptNormalized == 'neto');
    expect(netoGroup.totalAmount, 150.5);
    expect(netoGroup.count, 2);

    final concepts = await conceptRepository.watchTopConcepts().first;
    final netoConcept = concepts.firstWhere((c) => c.normalizedName == 'neto');
    expect(netoConcept.usageCount, 2);
  });

  test('Validar eliminacion reactiva de gastos', () async {
    final now = DateTime.now();

    await expenseRepository.addExpense(
      amount: 80.0,
      concept: 'Renta',
      date: now,
    );

    var expenses = await expenseRepository.watchAllExpenses().first;
    expect(expenses.length, 1);

    final expenseId = expenses.first.id;
    await expenseRepository.deleteExpense(expenseId);

    expenses = await expenseRepository.watchAllExpenses().first;
    expect(expenses, isEmpty);
  });
}
