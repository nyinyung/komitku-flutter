import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryState {
  final List<String> categories;
  final Map<String, String> taskCategories;

  const CategoryState({
    this.categories = const ['my first task'],
    this.taskCategories = const {},
  });

  CategoryState copyWith({
    List<String>? categories,
    Map<String, String>? taskCategories,
  }) {
    return CategoryState(
      categories: categories ?? this.categories,
      taskCategories: taskCategories ?? this.taskCategories,
    );
  }
}

class CategoryNotifier extends Notifier<CategoryState> {
  @override
  CategoryState build() => const CategoryState();

  void assignTaskToLastCategory(String taskId) {
    if (state.categories.isEmpty) return;

    final assignments = Map<String, String>.from(state.taskCategories);

    assignments[taskId] = state.categories.last;

    state = state.copyWith(taskCategories: assignments);
  }

  void assignUncategorizedTasks(List<String> taskIds) {
    final assignments = Map<String, String>.from(state.taskCategories);

    bool changed = false;

    for (final id in taskIds) {
      if (!assignments.containsKey(id)) {
        assignments[id] = state.categories.first;
        changed = true;
      }
    }

    if (changed) {
      state = state.copyWith(taskCategories: assignments);
    }
  }

  void addCategory(String name) {
    final value = name.trim();
    if (value.isEmpty || state.categories.contains(value)) return;

    state = state.copyWith(categories: [...state.categories, value]);
  }

  void editCategory(String oldName, String newName) {
    final value = newName.trim();

    if (value.isEmpty || state.categories.contains(value)) return;

    final categories = state.categories
      ..map((e) => e == oldName ? value : e).toList();

    final assignments = Map<String, String>.from(state.taskCategories);

    assignments.updateAll(
      (id, category) => category == oldName ? value : category,
    );

    state = state.copyWith(categories: categories, taskCategories: assignments);
  }

  void deleteCategory(String name) {
    final categories = state.categories.where((e) => e != name).toList();
    final assignments = Map<String, String>.from(state.taskCategories);
    assignments.removeWhere((id, category) => category == name);
    state = state.copyWith(categories: categories, taskCategories: assignments);
  }

  void moveTask(String taskId, String category) {
    if (!state.categories.contains(category)) return;
    final assignments = Map<String, String>.from(state.taskCategories);
    assignments[taskId] = category;
    state = state.copyWith(taskCategories: assignments);
  }

  void removeTaskFromCategory(String taskId) {
    final assignments = Map<String, String>.from(state.taskCategories);
    assignments.remove(taskId);
    state = state.copyWith(taskCategories: assignments);
  }

  String? getTaskCategory(String taskId) {
    return state.taskCategories[taskId];
  }
}

final categoryProvider = NotifierProvider<CategoryNotifier, CategoryState>(
  CategoryNotifier.new,
);
