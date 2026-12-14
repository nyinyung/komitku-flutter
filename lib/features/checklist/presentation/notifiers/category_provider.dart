import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/task_category.dart';
import 'repository_provider.dart';

final categoriesProvider = StreamProvider.family<List<TaskCategory>, int>((
  ref,
  directoryId,
) {
  return ref.watch(repositoryProvider).watchCategories(directoryId);
});

class CategoryNotifier extends Notifier<int> {
  @override
  int build() => 0;

  Future<void> addCategory(int directoryId, String name) async {
    await ref.read(repositoryProvider).addCategory(directoryId, name);
    state++;
  }

  Future<void> editCategory(int id, String name) async {
    await ref.read(repositoryProvider).editCategory(id, name);
    state++;
  }

  Future<void> deleteCategory(int id) async {
    await ref.read(repositoryProvider).deleteCategory(id);
    state++;
  }

  Future<void> moveTask(int taskId, int categoryId) async {
    await ref.read(repositoryProvider).assignTaskCategory(taskId, categoryId);
    state++;
  }
}

final categoryProvider = NotifierProvider<CategoryNotifier, int>(
  CategoryNotifier.new,
);
