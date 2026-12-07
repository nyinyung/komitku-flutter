import 'package:drift/drift.dart';

@DataClassName('DirectoryRow')
class DirectoryTable extends Table {
  @override
  String get tableName => 'directories';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
}

@DataClassName('TaskRow')
class TaskTable extends Table {
  @override
  String get tableName => 'tasks';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get directoryId => integer().references(DirectoryTable, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
}