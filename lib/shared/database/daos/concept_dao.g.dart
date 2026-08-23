// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'concept_dao.dart';

// ignore_for_file: type=lint
mixin _$ConceptDaoMixin on DatabaseAccessor<AppDatabase> {
  $ConceptsTableTable get conceptsTable => attachedDatabase.conceptsTable;
  ConceptDaoManager get managers => ConceptDaoManager(this);
}

class ConceptDaoManager {
  final _$ConceptDaoMixin _db;
  ConceptDaoManager(this._db);
  $$ConceptsTableTableTableManager get conceptsTable =>
      $$ConceptsTableTableTableManager(_db.attachedDatabase, _db.conceptsTable);
}
