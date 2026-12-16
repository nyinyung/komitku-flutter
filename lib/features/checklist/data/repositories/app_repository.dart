import '../models/task.dart';
import '../models/task_directory.dart';
import '../models/task_category.dart';

abstract class AppRepository {
  Stream<List<TaskDirectory>> watchDirectories();
  Stream<List<Task>> watchTasks();

  Stream<List<TaskCategory>> watchCategories(int directoryId);

  Future<List<TaskCategory>> getCategories(int directoryId);

  Future<void> addDirectory(String name);
  Future<void> deleteDirectory(int id);

  Future<void> addCategory(int directoryId, String name);
  Future<void> editCategory(int id, String name);
  Future<void> deleteCategory(int id);

  Future<void> assignTaskCategory(int taskId, int? categoryId);

  Future<void> addTask(String title, int directoryId);
  Future<void> setDone(int id, bool isDone);
  Future<void> editTask(int id, String title);
  Future<void> moveTask(int id, int directoryId);
  Future<void> deleteTask(int id);
  Future<void> clearDone(int? directoryId);
  Future<void> resetAllTask(int? directoryId);
}
