// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_dao.dart';

// ignore_for_file: type=lint
mixin _$ExpenseDaoMixin on DatabaseAccessor<AppDatabase> {
  $ExpensesTableTable get expensesTable => attachedDatabase.expensesTable;
  $ConceptsTableTable get conceptsTable => attachedDatabase.conceptsTable;
  ExpenseDaoManager get managers => ExpenseDaoManager(this);
}

class ExpenseDaoManager {
  final _$ExpenseDaoMixin _db;
  ExpenseDaoManager(this._db);
  $$ExpensesTableTableTableManager get expensesTable =>
      $$ExpensesTableTableTableManager(_db.attachedDatabase, _db.expensesTable);
  $$ConceptsTableTableTableManager get conceptsTable =>
      $$ConceptsTableTableTableManager(_db.attachedDatabase, _db.conceptsTable);
}
