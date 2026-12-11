import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/progress_calculator.dart';
import '../../data/models/task.dart';
import 'directory_provider.dart';
import '../../data/repositories/app_repository.dart';
import 'repository_provider.dart';
import '../notifiers/category_provider.dart';

class TaskNotifier extends Notifier<List<Task>> {
  AppRepository get _repo => ref.read(repositoryProvider);

  @override
  List<Task> build() {
    final sub = _repo.watchTasks().listen((list) {
      state = list;
    });
    ref.onDispose(sub.cancel);
    return [];
  }

  Future<void> addTask(String title, int directoryId) async {
    final text = title.trim();
    if (text.isEmpty) return;

    final previousIds = state.map((task) => task.id).toSet();

    await _repo.addTask(text, directoryId);

    final updatedTasks = await _repo.watchTasks().first;

    final newTasks = updatedTasks.where(
      (task) =>
          !previousIds.contains(task.id) &&
          task.title == text &&
          task.directoryId == directoryId,
    );

    if (newTasks.isNotEmpty) {
      ref
          .read(categoryProvider.notifier)
          .assignTaskToLastCategory(newTasks.first.id.toString());
    }
  }

  void toogleTask(int id) {
    final index = state.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _repo.setDone(id, !state[index].isDone);
  }

  void editTask(int id, String newTitle) {
    final text = newTitle.trim();
    if (text.isEmpty) return;
    _repo.editTask(id, text);
  }

  void moveTask(int id, int newDirectoryId) {
    _repo.moveTask(id, newDirectoryId);
  }

  void deleteTask(int id) {
    _repo.deleteTask(id);
  }

  void clearDone(int? directoryId) {
    _repo.clearDone(directoryId);
  }

  void deletedByDirectory(int directoryId) {
    state = state.where((t) => t.directoryId != directoryId).toList();
  }

  void resetAllTask(int? directoryId) {
    state = [
      for (final task in state)
        if (directoryId == null || task.directoryId == directoryId)
          Task(
            id: task.id,
            title: task.title,
            directoryId: task.directoryId,
            isDone: false,
          )
        else
          task,
    ];
  }
}

final taskProvider = NotifierProvider<TaskNotifier, List<Task>>(
  TaskNotifier.new,
);

final filteredTaskProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(taskProvider);
  final directories = ref.watch(directoryProvider);
  final selectedId = ref.watch(selectedDirectoryProvider);

  final targetId = selectedId ?? directories.firstOrNull?.id;

  if (targetId == null) return [];

  return tasks.where((t) => t.directoryId == targetId).toList();
});

final progressProvider = Provider<double>((ref) {
  final tasks = ref.watch(filteredTaskProvider);
  final done = tasks.where((t) => t.isDone).length;

  return calculateProgress(done, tasks.length);
});

final directoryProgressProvider = Provider.family((ref, dirId) {
  final tasks = ref.watch(taskProvider).where((t) => t.directoryId == dirId);
  final done = tasks.where((t) => t.isDone).length;

  return calculateProgress(done, tasks.length);
});
