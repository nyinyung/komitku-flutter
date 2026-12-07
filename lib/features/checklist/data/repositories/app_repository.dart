import '../models/task.dart';
import '../models/task_directory.dart';

abstract class AppRepository {
  Stream<List<TaskDirectory>> watchDirectories();
  Stream<List<Task>> watchTasks();

  Future<void> addDirectory(String name);
  Future<void> deleteDirectory(int id);

  Future<void> addTask(String title, int directoryId);
  Future<void> setDone(int id, bool isDone);
  Future<void> editTask(int id, String title);
  Future<void> moveTask(int id, int directoryId);
  Future<void> deleteTask(int id);
  Future<void> clearDone(int? directoryId);
}