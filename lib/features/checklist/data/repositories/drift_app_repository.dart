import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/database/app_database.dart';
import '../models/task.dart';
import '../models/task_directory.dart';
import 'app_repository.dart';
import '../models/task_category.dart';

class DriftAppRepository implements AppRepository {
  DriftAppRepository(this._db);

  final AppDatabase _db;

  TaskDirectory _toDirectory(DirectoryRow row) {
    return TaskDirectory(id: row.id, name: row.name);
  }

  Task _toTask(TaskRow row) {
    return Task(
      id: row.id,
      title: row.title,
      directoryId: row.directoryId,
      categoryId: row.categoryId,
      isDone: row.isDone,
    );
  }

  TaskCategory _toCategory(CategoryRow row) {
    return TaskCategory(
      id: row.id,
      name: row.name,
      directoryId: row.directoryId,
    );
  }

  @override
  Stream<List<TaskCategory>> watchCategories(int directoryId) {
    final query = _db.select(_db.categoryTable)
      ..where((t) => t.directoryId.equals(directoryId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);

    return query.watch().map((rows) => rows.map(_toCategory).toList());
  }

  @override
  Future<List<TaskCategory>> getCategories(int directoryId) async {
    final query = _db.select(_db.categoryTable)
      ..where((t) => t.directoryId.equals(directoryId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);

    final rows = await query.get();
    return rows.map(_toCategory).toList();
  }

  @override
  Future<void> addCategory(int directoryId, String name) async {
    final value = name.trim();
    if (value.isEmpty) return;

    final existing =
        await (_db.select(_db.categoryTable)..where(
              (t) => t.directoryId.equals(directoryId) & t.name.equals(value),
            ))
            .getSingleOrNull();

    if (existing != null) return;

    await _db
        .into(_db.categoryTable)
        .insert(
          CategoryTableCompanion.insert(name: value, directoryId: directoryId),
        );
  }

  @override
  Future<void> editCategory(int id, String name) async {
    final value = name.trim();
    if (value.isEmpty) return;

    final category = await (_db.select(
      _db.categoryTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();

    if (category == null) return;

    final duplicate =
        await (_db.select(_db.categoryTable)..where(
              (t) =>
                  t.directoryId.equals(category.directoryId) &
                  t.name.equals(value) &
                  t.id.isNotIn([id]),
            ))
            .getSingleOrNull();

    if (duplicate != null) return;

    await (_db.update(_db.categoryTable)..where((t) => t.id.equals(id))).write(
      CategoryTableCompanion(name: Value(value)),
    );
  }

  @override
  Future<void> deleteCategory(int id) async {
    await (_db.delete(_db.categoryTable)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> assignTaskCategory(int taskId, int? categoryId) async {
    final task = await (_db.select(
      _db.taskTable,
    )..where((t) => t.id.equals(taskId))).getSingleOrNull();

    if (task == null) return;

    if (categoryId != null) {
      final category =
          await (_db.select(_db.categoryTable)..where(
                (t) =>
                    t.id.equals(categoryId) &
                    t.directoryId.equals(task.directoryId),
              ))
              .getSingleOrNull();

      if (category == null) return;
    }

    await (_db.update(_db.taskTable)..where((t) => t.id.equals(taskId))).write(
      TaskTableCompanion(categoryId: Value(categoryId)),
    );
  }

  @override
  Stream<List<TaskDirectory>> watchDirectories() {
    final query = _db.select(_db.directoryTable)
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return query.watch().map((rows) => rows.map(_toDirectory).toList());
  }

  @override
  Stream<List<Task>> watchTasks() {
    final query = _db.select(_db.taskTable)
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return query.watch().map((rows) => rows.map(_toTask).toList());
  }

  @override
  Future<void> addDirectory(String name) async {
    await _db
        .into(_db.directoryTable)
        .insert(DirectoryTableCompanion.insert(name: name));
  }

  @override
  Future<void> deleteDirectory(int id) async {
    await _db.transaction(() async {
      final deletedTasks = await (_db.delete(
        _db.taskTable,
      )..where((t) => t.directoryId.equals(id))).go();
      final deletedDirs = await (_db.delete(
        _db.directoryTable,
      )..where((t) => t.id.equals(id))).go();
      debugPrint(
        'Hapus Dir ID $id -> Task terhapus: $deletedTasks, Dir terhapus: $deletedDirs',
      );
    });
  }

  @override
  Future<void> addTask(String title, int directoryId) async {
    await _db
        .into(_db.taskTable)
        .insert(
          TaskTableCompanion.insert(title: title, directoryId: directoryId),
        );
  }

  @override
  Future<void> setDone(int id, bool isDone) async {
    await (_db.update(_db.taskTable)..where((t) => t.id.equals(id))).write(
      TaskTableCompanion(isDone: Value(isDone)),
    );
  }

  @override
  Future<void> editTask(int id, String title) async {
    await (_db.update(_db.taskTable)..where((t) => t.id.equals(id))).write(
      TaskTableCompanion(title: Value(title)),
    );
  }

  @override
  Future<void> moveTask(int id, int directoryId) async {
    await (_db.update(_db.taskTable)..where((t) => t.id.equals(id))).write(
      TaskTableCompanion(
        directoryId: Value(directoryId),
        categoryId: const Value(null),
      ),
    );
  }

  @override
  Future<void> deleteTask(int id) async {
    await (_db.delete(_db.taskTable)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> clearDone(int? directoryId) async {
    final query = _db.delete(_db.taskTable)
      ..where((t) {
        final done = t.isDone.equals(true);
        return directoryId == null
            ? done
            : done & t.directoryId.equals(directoryId);
      });
    await query.go();
  }

  @override
  Future<void> resetAllTask(int? directoryId) async {
    final query = _db.update(_db.taskTable)
      ..where(
        (tbl) => directoryId == null
            ? const Constant(true)
            : tbl.directoryId.equals(directoryId),
      );

    await query.write(const TaskTableCompanion(isDone: Value(false)));
  }
}
