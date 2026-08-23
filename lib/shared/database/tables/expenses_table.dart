import 'package:drift/drift.dart';

@DataClassName('ExpenseTableData')
class ExpensesTable extends Table {
  @override
  String get tableName => 'expenses';

  TextColumn get id => text()();
  RealColumn get amount => real()();
  TextColumn get concept => text()();
  TextColumn get conceptNormalized => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
