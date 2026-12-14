import 'package:flutter/material.dart';

import '../../../data/models/task.dart';
import 'task_tile.dart';

class DraggableTaskTile extends StatelessWidget {
  const DraggableTaskTile({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<int>(
      data: task.id,
      delay: const Duration(milliseconds: 150),

      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: MediaQuery.of(context).size.width - 32,
          child: Opacity(
            opacity: 0.85,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF303040),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                task.title,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),

      childWhenDragging: Opacity(opacity: 0.25, child: TaskTile(task: task)),

      child: TaskTile(task: task),
    );
  }
}

class CategoryTaskList extends StatelessWidget {
  const CategoryTaskList({
    super.key,
    required this.tasks,
    required this.categoryId,
  });

  final List<Task> tasks;
  final int? categoryId;

  @override
  Widget build(BuildContext context) {
    final filteredTasks = tasks
        .where((task) => task.categoryId == categoryId)
        .toList();

    if (filteredTasks.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Text(
            'Belum ada task',
            style: TextStyle(color: Colors.white38),
          ),
        ),
      );
    }

    return Column(
      children: filteredTasks.map((task) {
        return DraggableTaskTile(key: ValueKey(task.id), task: task);
      }).toList(),
    );
  }
}
